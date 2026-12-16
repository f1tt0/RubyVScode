require_relative 'tracker'
require_relative 'errors'

module ExpenseTracker
  # Консольне меню: читає введення користувача і показує результати.
  # Уся логіка роботи з витратами - у Tracker, тут лише діалог з користувачем.
  class Menu
    CATEGORY_NAMES = {
      'food' => 'їжа',
      'transport' => 'транспорт',
      'study' => 'навчання',
      'entertainment' => 'розваги',
      'other' => 'інше'
    }.freeze

    YES_ANSWERS = %w[y yes т так].freeze
    NO_ANSWERS = %w[n no н ні].freeze

    def initialize(tracker)
      @tracker = tracker
    end

    def run
      puts '=== ExpenseTracker: облік витрат ==='
      show_load_info

      loop do
        puts
        puts '--- Головне меню ---'
        puts '1 - Додати витрату'
        puts '2 - Переглянути всі витрати'
        puts '3 - Фільтрувати витрати'
        puts '4 - Видалити витрату'
        puts '5 - Статистика'
        puts '6 - Імпорт з JSON-файла'
        puts '0 - Вихід'
        print 'Ваш вибір: '

        choice = read_line
        break if choice.nil? # кінець введення (Ctrl+Z / Ctrl+D)

        case choice
        when '1' then run_action { add_expense }
        when '2' then show_all
        when '3' then filter_menu
        when '4' then run_action { delete_expense }
        when '5' then statistics_menu
        when '6' then run_action { import_expenses }
        when '0' then break
        else puts 'Немає такого пункту меню. Введіть число від 0 до 6.'
        end
      end

      puts 'До побачення!'
    end

    private

    # Виконує дію з блоку. Якщо користувач ввів порожній рядок - дію скасовано,
    # повертаємось у меню, звідки дію було викликано
    def run_action
      yield
    rescue InputCancelled
      puts 'Дію скасовано.'
    end

    def show_load_info
      if @tracker.new_file?
        puts "Файл даних ще не створено, починаємо з порожнього списку (#{@tracker.file_path})."
      else
        puts "Завантажено записів: #{@tracker.count}."
      end
    end

    # --- 1. Додавання ---

    def add_expense
      puts
      puts '--- Нова витрата (порожній рядок - скасувати) ---'
      date = ask_date('Дата (YYYY-MM-DD): ')
      amount = ask_amount
      category = ask_category
      description = ask_description

      expense = @tracker.add(
        date: date,
        amount_in_kopecks: amount,
        category: category,
        description: description
      )
      puts "Витрату додано і збережено, id = #{expense.id}."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Витрату НЕ додано: список залишився таким, як був до цієї дії.'
    end

    # --- 2. Перегляд ---

    def show_all
      puts
      puts '--- Усі витрати ---'
      show_list(@tracker.all, 'Записів ще немає.')
    end

    # --- 3. Фільтрація ---

    def filter_menu
      loop do
        puts
        puts '--- Фільтрація ---'
        puts '1 - За категорією'
        puts '2 - За періодом'
        puts '3 - За категорією і періодом'
        puts '0 - Назад'
        print 'Ваш вибір: '

        choice = read_line
        return if choice.nil? || choice == '0'

        case choice
        when '1' then run_action { filter_by(category: ask_category) }
        when '2' then run_action { filter_by_period }
        when '3' then run_action { filter_by_category_and_period }
        else puts 'Немає такого пункту. Введіть 0, 1, 2 або 3.'
        end
      end
    end

    def filter_by_period
      from, to = ask_period
      filter_by(from: from, to: to)
    end

    def filter_by_category_and_period
      category = ask_category
      from, to = ask_period
      filter_by(category: category, from: from, to: to)
    end

    def filter_by(category: nil, from: nil, to: nil)
      puts
      title = 'Результат фільтра:'
      title += " категорія #{category};" if category
      title += " період #{from} - #{to};" if from
      puts title
      show_list(@tracker.filter(category: category, from: from, to: to),
                'Витрат за цими умовами не знайдено.')
    end

    # --- 4. Видалення ---

    def delete_expense
      puts
      if @tracker.empty?
        puts 'Записів немає, видаляти нічого.'
        return
      end

      puts '--- Видалення витрати (порожній рядок - скасувати) ---'
      id = ask_id
      expense = @tracker.find(id)

      if expense.nil?
        puts "Витрати з id #{id} немає."
        return
      end

      print_table([expense])
      unless confirm?('Видалити цю витрату? (y/n): ')
        puts 'Видалення скасовано.'
        return
      end

      @tracker.delete(id)
      puts "Витрату з id #{id} видалено, зміни збережено."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Витрату НЕ видалено: список залишився таким, як був до цієї дії.'
    end

    # --- 5. Статистика ---

    def statistics_menu
      loop do
        puts
        puts '--- Статистика ---'
        puts '1 - Загальна статистика'
        puts '2 - Сума за період'
        puts '0 - Назад'
        print 'Ваш вибір: '

        choice = read_line
        return if choice.nil? || choice == '0'

        case choice
        when '1' then show_statistics
        when '2' then run_action { show_period_total }
        else puts 'Немає такого пункту. Введіть 0, 1 або 2.'
        end
      end
    end

    def show_statistics
      puts
      puts "Кількість записів: #{@tracker.count}"
      puts "Загальна сума: #{money(@tracker.total)} грн"

      puts
      puts 'Сума за категоріями:'
      @tracker.totals_by_category.each do |category, amount|
        puts "  #{category_label(category).ljust(28)} #{money(amount).rjust(12)} грн"
      end

      puts
      largest = @tracker.largest
      if largest.empty?
        puts 'Найбільша витрата: записів немає, сума 0.00 грн.'
      else
        puts "Найбільша витрата (#{money(largest.first.amount_in_kopecks)} грн), записів: #{largest.size}"
        print_table(largest)
      end
    end

    def show_period_total
      from, to = ask_period
      expenses = @tracker.filter(from: from, to: to)

      puts
      if expenses.empty?
        puts "За період #{from} - #{to} витрат немає."
      else
        puts "За період #{from} - #{to} записів: #{expenses.size}."
      end
      puts "Сума за період: #{money(@tracker.total(expenses))} грн"
    end

    # --- 6. Імпорт ---

    def import_expenses
      puts
      puts '--- Імпорт з JSON (порожній рядок - скасувати) ---'
      puts "Шлях вказується відносно папки, з якої запущено програму (#{Dir.pwd}),"
      puts 'наприклад: data/import_example.json'
      # expand_path робить повний шлях, щоб у повідомленнях було видно, де саме шукали файл
      path = File.expand_path(ask('Шлях до файла: '))

      imported = @tracker.import(path)
      puts "Імпортовано і збережено записів: #{imported.size}."
      print_table(imported)
    rescue DataError => e
      puts 'Імпорт не виконано, жодного запису не додано. Проблеми:'
      e.message.split("\n").each { |line| puts "  - #{line}" }
    rescue FileError => e
      puts "Імпорт не виконано: #{e.message}"
      puts 'Наявні записи не змінено.'
    end

    # --- Виведення ---

    # Таблиця + кількість і сума. Для порожнього списку - повідомлення і нульова сума
    def show_list(expenses, empty_message)
      if expenses.empty?
        puts empty_message
        puts 'Сума: 0.00 грн'
        return
      end

      print_table(expenses)
      puts "Записів: #{expenses.size}, сума: #{money(@tracker.total(expenses))} грн"
    end

    def print_table(expenses)
      puts "#{'ID'.ljust(5)}#{'Дата'.ljust(12)}#{'Сума, грн'.rjust(12)}  #{'Категорія'.ljust(15)}Опис"
      puts '-' * 70
      expenses.each do |expense|
        puts "#{expense.id.to_s.ljust(5)}#{expense.date.ljust(12)}" \
             "#{money(expense.amount_in_kopecks).rjust(12)}  " \
             "#{expense.category.ljust(15)}#{expense.description}"
      end
    end

    # 12550 копійок -> "125.50"
    def money(kopecks)
      hryvnias = kopecks / 100
      rest = kopecks % 100
      "#{hryvnias}.#{rest.to_s.rjust(2, '0')}"
    end

    def category_label(category)
      "#{category} (#{CATEGORY_NAMES[category]})"
    end

    # --- Введення ---

    # Рядок без крайніх пробілів, або nil, якщо введення закінчилось
    def read_line
      input = gets
      return nil if input.nil?

      input.strip
    end

    # Питання, на яке потрібна відповідь. Порожній рядок або кінець введення - скасування
    def ask(prompt)
      print prompt
      input = read_line
      raise InputCancelled if input.nil? || input.empty?

      input
    end

    # Далі кожен ask_* питає, поки не отримає коректне значення

    def ask_date(prompt)
      loop do
        text = ask(prompt)
        begin
          return Expense.check_date(text)
        rescue ValidationError => e
          puts "Помилка: #{e.message}. Спробуйте ще раз."
        end
      end
    end

    # Період: початкова дата не може бути пізнішою за кінцеву
    def ask_period
      loop do
        from = ask_date('Початкова дата (YYYY-MM-DD): ')
        to = ask_date('Кінцева дата (YYYY-MM-DD): ')
        return [from, to] if from <= to

        puts "Помилка: початкова дата #{from} пізніша за кінцеву #{to}. Введіть період ще раз."
      end
    end

    def ask_amount
      loop do
        text = ask('Сума в копійках (наприклад, 12550 = 125.50 грн): ')
        begin
          # Integer(..., 10), а не to_i: "abc".to_i дає 0, "12abc".to_i дає 12,
          # а Integer викине ArgumentError
          return Expense.check_amount(Integer(text, 10))
        rescue ArgumentError
          puts 'Помилка: введіть ціле число копійок, без крапки, коми та літер.'
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def ask_category
      puts 'Категорії:'
      Expense::CATEGORIES.each_with_index do |category, index|
        puts "  #{index + 1} - #{category_label(category)}"
      end

      loop do
        text = ask('Категорія (номер або назва): ').downcase

        # можна ввести номер зі списку або назву англійською
        if text.match?(/\A\d+\z/) && text.to_i.between?(1, Expense::CATEGORIES.size)
          return Expense::CATEGORIES[text.to_i - 1]
        end
        return text if Expense::CATEGORIES.include?(text)

        puts "Помилка: немає такої категорії. Введіть номер від 1 до #{Expense::CATEGORIES.size} або назву."
      end
    end

    def ask_description
      loop do
        text = ask("Опис (до #{Expense::MAX_DESCRIPTION_LENGTH} символів): ")
        begin
          return Expense.check_description(text)
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def ask_id
      loop do
        text = ask('id витрати: ')
        begin
          return Expense.check_id(Integer(text, 10))
        rescue ArgumentError
          puts 'Помилка: id - це ціле число.'
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def confirm?(prompt)
      loop do
        answer = ask(prompt).downcase
        return true if YES_ANSWERS.include?(answer)
        return false if NO_ANSWERS.include?(answer)

        puts 'Введіть y (так) або n (ні).'
      end
    end
  end
end
