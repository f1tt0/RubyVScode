require_relative 'gradebook'
require_relative 'report'
require_relative 'errors'

module StudentGrades
  # Консольне меню: читає введення користувача і показує результати.
  # Розрахунки - у Gradebook, текст таблиць - у Report, тут лише діалог.
  class Menu
    YES_ANSWERS = %w[y yes т так].freeze
    NO_ANSWERS = %w[n no н ні].freeze

    def initialize(gradebook, report_path)
      @gradebook = gradebook
      @report_path = report_path
    end

    def run
      loop do
        puts
        puts '--- Головне меню ---'
        puts '1 - Усі студенти та оцінки'
        puts '2 - Середній бал студентів'
        puts '3 - Найвищий і найнижчий середній бал'
        puts '4 - Середній бал за предметами'
        puts '5 - Пошук студента за іменем'
        puts '6 - Додати оцінку'
        puts '7 - Редагувати оцінку'
        puts '8 - Видалити оцінку'
        puts '9 - Сформувати звіт у report.txt'
        puts '0 - Вихід'
        print 'Ваш вибір: '

        choice = read_line
        break if choice.nil? # кінець введення (Ctrl+Z / Ctrl+D)

        case choice
        when '1' then show_section('Усі студенти та оцінки',
                                   Report.students_section(@gradebook, @gradebook.students))
        when '2' then show_section('Середній бал студентів', Report.averages_section(@gradebook))
        when '3' then show_section('Найвищий і найнижчий середній бал',
                                   Report.best_worst_section(@gradebook))
        when '4' then show_section('Середній бал за предметами', Report.subjects_section(@gradebook))
        when '5' then run_action { search_student }
        when '6' then run_action { add_grade }
        when '7' then run_action { edit_grade }
        when '8' then run_action { delete_grade }
        when '9' then save_report
        when '0' then break
        else puts 'Немає такого пункту меню. Введіть число від 0 до 9.'
        end
      end

      puts 'До побачення!'
    end

    private

    # Виконує дію з блоку. Порожній рядок у будь-якому питанні скасовує дію
    def run_action
      yield
    rescue InputCancelled
      puts 'Дію скасовано.'
    end

    def show_section(title, lines)
      puts
      puts "--- #{title} ---"
      puts lines
    end

    # --- Пошук ---

    def search_student
      puts
      query = ask("Ім'я або його частина (порожній рядок - скасувати): ")
      names = @gradebook.search(query)

      if names.empty?
        puts "Студентів, чиє ім'я містить «#{query}», не знайдено."
        return
      end

      show_section("Знайдено студентів: #{names.size}", Report.students_section(@gradebook, names))
    end

    # --- Додавання, редагування, видалення ---

    def add_grade
      puts
      puts '--- Нова оцінка (порожній рядок - скасувати) ---'
      name = ask_valid("Ім'я студента: ") { |text| GradeRecord.check_name(text) }
      subject = ask_valid('Предмет: ') { |text| GradeRecord.check_subject(text) }
      grade = ask_grade('Оцінка (0-100): ')

      new_student = @gradebook.records_of(name).empty?
      record = @gradebook.add(name: name, subject: subject, grade: grade)

      puts "Новий студент #{record.name} доданий до журналу." if new_student
      puts "Оцінку додано і збережено: #{record.name}, #{record.subject}, #{record.grade}."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Оцінку НЕ додано: журнал залишився таким, як був до цієї дії.'
    end

    def edit_grade
      puts
      puts '--- Редагування оцінки (порожній рядок - скасувати) ---'
      record = choose_record
      return if record.nil?

      new_grade = ask_grade("Нова оцінка замість #{record.grade} (0-100): ")
      if new_grade == record.grade
        puts 'Оцінка не змінилась, зберігати нічого.'
        return
      end

      @gradebook.update(record, new_grade)
      puts "Оцінку змінено і збережено: #{record.name}, #{record.subject}: " \
           "#{record.grade} -> #{new_grade}."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Оцінку НЕ змінено: журнал залишився таким, як був до цієї дії.'
    end

    def delete_grade
      puts
      puts '--- Видалення оцінки (порожній рядок - скасувати) ---'
      record = choose_record
      return if record.nil?

      unless confirm?("Видалити оцінку #{record.name}, #{record.subject}, #{record.grade}? (y/n): ")
        puts 'Видалення скасовано.'
        return
      end

      @gradebook.delete(record)
      puts 'Оцінку видалено, зміни збережено.'
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Оцінку НЕ видалено: журнал залишився таким, як був до цієї дії.'
    end

    # Питає ім'я студента і номер його оцінки. Повертає обраний запис або nil
    def choose_record
      if @gradebook.empty?
        puts 'У журналі ще немає оцінок.'
        return nil
      end

      records = ask_student_records
      puts "Оцінки студента #{records.first.name}:"
      records.each_with_index do |record, index|
        puts "  #{index + 1}. #{record.subject} - #{record.grade}"
      end

      number = ask_number("Номер оцінки (1-#{records.size}): ", records.size)
      records[number - 1]
    end

    # Питає ім'я, поки не знайдеться студент з таким іменем
    def ask_student_records
      loop do
        name = ask("Ім'я студента: ")
        records = @gradebook.records_of(name)
        return records unless records.empty?

        puts "Студента «#{name}» немає. У журналі: #{@gradebook.students.join(', ')}."
      end
    end

    # --- Звіт ---

    def save_report
      text = Report.build(@gradebook)
      Report.save(@report_path, text)

      puts
      puts text
      puts "Звіт збережено у файл: #{@report_path}"
    rescue FileError => e
      puts "Помилка: #{e.message}"
    end

    # --- Введення ---

    # Рядок без крайніх пробілів, або nil, якщо введення закінчилось
    def read_line
      input = $stdin.gets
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

    # Питає, поки перевірка з блоку не пройде. Блок повертає значення або
    # викидає ValidationError - тоді показуємо помилку і питаємо ще раз
    def ask_valid(prompt)
      loop do
        text = ask(prompt)
        begin
          return yield(text)
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def ask_grade(prompt)
      ask_valid(prompt) { |text| GradeRecord.parse_grade(text) }
    end

    # Номер від 1 до max
    def ask_number(prompt, max)
      loop do
        text = ask(prompt)
        return text.to_i if text.match?(/\A\d+\z/) && text.to_i.between?(1, max)

        puts "Помилка: введіть номер від 1 до #{max}."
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
