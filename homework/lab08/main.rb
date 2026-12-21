# Лабораторна робота 8: універсальна система перевірки даних користувачів
# Block, Proc, Lambda і замикання. Запуск: ruby main.rb

require_relative 'lib/validation'

# Початкові дані. freeze забороняє їх змінювати: якщо якийсь метод спробує
# змінити користувача чи масив, Ruby викине FrozenError
USERS = [
  { name: 'Anna Kovalenko', age: 25, email: 'anna@example.com', password: 'Secret123' },
  { name: 'Ivan', age: 19, email: 'ivan@school.ua', password: 'Qwerty2026',
    parent_email: 'mama@example.com' },
  { name: 'Ol', age: 16, email: 'oleg-at-mail.com', password: 'abc' },
  { name: 'Maria', age: 20, email: 'maria@uni.edu', password: 'password', parent_email: 'tato@' },
  { name: '   ', age: '30', email: 'test@test', password: 'ДовгийПароль1' },
  { name: 'Petro Petrenko', age: 101, password: 'NoDigitsHere' },
  { name: 'Sofia', age: 45, email: 'sofia@mail.com', password: 'Sofia2000' }
].map { |user| user.freeze }.freeze

FIELD_NAMES = {
  name: "Ім'я",
  age: 'Вік',
  email: 'Email',
  password: 'Пароль',
  parent_email: 'Email батьків'
}.freeze

# Proc для виведення звіту про одного користувача.
# Його передаємо в process_users замість блоку: &print_report перетворює Proc на блок
print_report = Proc.new do |user|
  errors = UserValidation.validate_user(user)
  title = UserValidation.blank?(user[:name]) ? '(без імені)' : user[:name].strip

  puts
  if UserValidation.valid?(errors)
    puts "#{title}: усі дані правильні"
  else
    puts "#{title}: знайдено помилки"
    errors.each do |field, messages|
      next if messages.empty?

      puts "  #{FIELD_NAMES[field]}: #{messages.join('; ')}"
    end
  end

  UserValidation.valid?(errors) # результат для підрахунку правильних
end

puts '=== Перевірка користувачів ==='
results = UserValidation.process_users(USERS, &print_report)

puts
puts "Правильних користувачів: #{results.count(true)} з #{USERS.size}"

# Той самий process_users зі звичайним блоком: збираємо імена користувачів з помилками
names_with_errors = UserValidation.process_users(USERS) do |user|
  user[:name].to_s.strip unless UserValidation.valid?(UserValidation.validate_user(user))
end
puts "З помилками: #{names_with_errors.compact.map { |name| name.empty? ? '(без імені)' : name }.join(', ')}"

# ---------- Результат validate_user як Hash (у форматі з завдання) ----------

puts
puts '=== Результат validate_user для користувача Ol ==='
p UserValidation.validate_user(USERS[2])

# ---------- Універсальний validate і замикання ----------

puts
puts '=== validate з власним набором правил ==='
min3 = UserValidation.create_min_length_validator(3)
min10 = UserValidation.create_min_length_validator(10)
# min3 і min10 - різні лямбди: кожна пам'ятає своє length
p UserValidation.validate('Ruby', [min3, min10])
p UserValidation.validate('abc', [UserValidation::REQUIRED] + UserValidation::PASSWORD_RULES)

# ---------- Перевірка початкових даних ----------

puts
puts '=== Перевірка початкових даних ==='
puts "USERS заморожений: #{USERS.frozen?}, кожен користувач заморожений: " \
     "#{USERS.all? { |user| user.frozen? }}"
puts "Ім'я третього користувача не змінилось: #{USERS[2][:name].inspect}"
