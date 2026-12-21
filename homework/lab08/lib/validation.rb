# Універсальна система перевірки даних користувачів.
#
# Правило валідації - це лямбда: приймає значення і повертає
#   nil     - якщо значення правильне;
#   рядок   - текст помилки, якщо неправильне.
# Тому правила легко складати в масиви і перевіряти всі підряд.
#
# Порожнє значення (nil або рядок з пробілів) перевіряє лише правило REQUIRED.
# Решта правил порожнє значення пропускають - так для відсутнього поля
# буде одна зрозуміла помилка "Поле обов'язкове", а не п'ять різних.
#
# Нічого не змінюємо у вхідних даних: лише читаємо user[...] і створюємо нові хеші й масиви.
module UserValidation
  # Чи значення порожнє: nil або рядок, що складається з пробілів
  def self.blank?(value)
    value.nil? || (value.is_a?(String) && value.strip.empty?)
  end

  # ---------- 3. Власні правила через замикання (Closure) ----------

  # Повертає лямбду, яка перевіряє мінімальну довжину рядка.
  # Замикання: лямбда створюється всередині методу і "запам'ятовує" length.
  # Метод уже завершився, а лямбда й далі бачить те length, з яким її створили:
  # create_min_length_validator(8) і create_min_length_validator(3) - два різні правила.
  def self.create_min_length_validator(length)
    lambda do |value|
      return nil if blank?(value) # return у лямбді виходить лише з лямбди
      return 'Значення повинно бути рядком' unless value.is_a?(String)

      "Мінімум #{length} символів" if value.length < length
    end
  end

  # Ще одне правило-замикання: перевірка рядка регулярним виразом.
  # Запам'ятовує pattern і message, тому з одного методу виходять правила
  # для email, цифри в паролі, великої літери в паролі - без повторення коду.
  def self.create_format_validator(pattern, message)
    lambda do |value|
      return nil if blank?(value)

      message unless value.is_a?(String) && pattern.match?(value)
    end
  end

  # ---------- 1. Правила валідації (Lambda) ----------

  REQUIRED = ->(value) { "Поле обов'язкове" if blank?(value) }

  # Ім'я - рядок від 3 до 30 символів (крайні пробіли не рахуються)
  NAME_RULE = lambda do |value|
    return nil if blank?(value)
    return "Ім'я повинно бути рядком" unless value.is_a?(String)

    "Ім'я повинно містити від 3 до 30 символів" unless value.strip.length.between?(3, 30)
  end

  # Вік - ціле число від 18 до 100. "25" (рядок) і 25.5 не підходять
  AGE_RULE = lambda do |value|
    return nil if blank?(value)
    return 'Вік повинен бути цілим числом' unless value.is_a?(Integer)

    'Вік повинен бути від 18 до 100' unless value.between?(18, 100)
  end

  # Email - базова перевірка: щось@щось.щось, без пробілів і другого @
  EMAIL_RULE = create_format_validator(/\A[^@\s]+@[^@\s]+\.[^@\s]+\z/, 'Некоректний email')

  # Пароль - кілька правил, щоб показати ВСІ проблеми одразу, а не лише першу.
  # [[:upper:]] - велика літера будь-якої абетки, зокрема кирилиці
  PASSWORD_RULES = [
    create_min_length_validator(8),
    create_format_validator(/\d/, 'Пароль повинен містити хоча б одну цифру'),
    create_format_validator(/[[:upper:]]/, 'Пароль повинен містити хоча б одну велику літеру')
  ].freeze

  # Набір правил для кожного поля користувача
  USER_VALIDATORS = {
    name: [REQUIRED, NAME_RULE],
    age: [REQUIRED, AGE_RULE],
    email: [REQUIRED, EMAIL_RULE],
    password: [REQUIRED] + PASSWORD_RULES
  }.freeze

  # ---------- 6. Умовна валідація ----------

  # Правила, які діють лише за певної умови. condition - лямбда, що отримує
  # всього користувача і вирішує, чи потрібно перевіряти поле.
  # Нову умову додаємо ще одним хешем у масив, не змінюючи validate_user.
  CONDITIONAL_VALIDATORS = [
    {
      field: :parent_email,
      # молодше 21 року - потрібен email батьків
      condition: ->(user) { user[:age].is_a?(Integer) && user[:age] < 21 },
      rules: [REQUIRED, EMAIL_RULE]
    }
  ].freeze

  # ---------- 2. Універсальний валідатор ----------

  # Перевіряє значення ВСІМА правилами (не зупиняється на першій помилці)
  # і повертає масив повідомлень про помилки. Порожній масив - помилок немає.
  # map збирає результати всіх правил, compact прибирає nil (правила без помилок).
  def self.validate(value, rules)
    rules.map { |rule| rule.call(value) }.compact
  end

  # ---------- 4. Валідація користувачів ----------

  # Повертає новий Hash: поле => масив помилок цього поля.
  def self.validate_user(user, validators = USER_VALIDATORS, conditional = CONDITIONAL_VALIDATORS)
    errors = {}

    validators.each do |field, rules|
      errors[field] = validate(user[field], rules)
    end

    # умовне поле перевіряється лише тоді, коли його умова справджується
    conditional.each do |item|
      field = item[:field]
      errors[field] = item[:condition].call(user) ? validate(user[field], item[:rules]) : []
    end

    errors
  end

  # Чи немає жодної помилки в результаті validate_user
  def self.valid?(errors)
    errors.values.all? { |messages| messages.empty? }
  end

  # ---------- 5. Обробка результатів (Block) ----------

  # Передає в блок кожного користувача і повертає масив результатів блоку.
  # Що робити з користувачем - вирішує блок.
  def self.process_users(users)
    raise ArgumentError, 'process_users потребує блок' unless block_given?

    users.map { |user| yield(user) }
  end
end
