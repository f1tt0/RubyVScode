require_relative 'expense'
require_relative 'json_file'
require_relative 'errors'

module ExpenseTracker
  # Список витрат: додавання, видалення, імпорт, фільтри, статистика.
  # Кожна зміна одразу зберігається у файл. Якщо зберегти не вдалося -
  # список у пам'яті повертається до попереднього стану.
  class Tracker
    attr_reader :file_path

    def initialize(file_path)
      @file_path = file_path
      @new_file = false
      @expenses = load_expenses
    end

    # Чи файла даних ще не було (перший запуск)
    def new_file?
      @new_file
    end

    def count
      @expenses.size
    end

    def empty?
      @expenses.empty?
    end

    # Усі витрати за датою, а для однакових дат - за id
    def all
      sorted(@expenses)
    end

    def find(id)
      @expenses.find { |expense| expense.id == id }
    end

    # Додає витрату з новим id і зберігає файл. Повертає створену витрату
    def add(date:, amount_in_kopecks:, category:, description:)
      expense = Expense.new(
        id: next_id,
        date: date,
        amount_in_kopecks: amount_in_kopecks,
        category: category,
        description: description
      )

      save_changes(@expenses + [expense])
      expense
    end

    # Видаляє витрату за id і зберігає файл. Повертає видалену витрату або nil
    def delete(id)
      expense = find(id)
      return nil if expense.nil?

      save_changes(@expenses.select { |item| item.id != id })
      expense
    end

    # Імпортує записи з JSON-файла. Повертає масив доданих витрат.
    # Правило "все або нічого": якщо хоч один запис некоректний, не додаємо жодного.
    # id з файла імпорту не використовуються - програма видає нові, починаючи з next_id,
    # тому вони не конфліктують з наявними.
    def import(path)
      records = JsonFile.read_array(path)
      raise DataError, 'у файлі немає жодного запису' if records.empty?

      imported = []
      errors = []
      id = next_id

      records.each_with_index do |record, index|
        begin
          imported << Expense.from_hash(record, id)
          id += 1
        rescue ValidationError => e
          errors << "запис №#{index + 1}: #{e.message}"
        end
      end

      raise DataError, errors.join("\n") unless errors.empty?

      save_changes(@expenses + imported)
      imported
    end

    # Фільтр: category - одна категорія, from/to - період включно з обома датами.
    # nil означає "без обмеження".
    def filter(category: nil, from: nil, to: nil)
      result = @expenses
      result = result.select { |expense| expense.category == category } if category
      # Дати у форматі YYYY-MM-DD можна порівнювати як рядки:
      # "2026-01-15" < "2026-02-01", бо рік, місяць і день мають фіксовану довжину
      result = result.select { |expense| expense.date >= from } if from
      result = result.select { |expense| expense.date <= to } if to
      sorted(result)
    end

    # Сума в копійках (усіх витрат або переданого списку)
    def total(expenses = @expenses)
      expenses.map { |expense| expense.amount_in_kopecks }.sum
    end

    # { "food" => 12550, "transport" => 0, ... } - для кожної категорії, навіть порожньої
    def totals_by_category
      result = {}
      Expense::CATEGORIES.each do |category|
        result[category] = total(filter(category: category))
      end
      result
    end

    # Найбільші витрати: якщо максимальна сума в кількох записах - повертаємо всі
    def largest
      return [] if empty?

      max_amount = @expenses.map { |expense| expense.amount_in_kopecks }.max
      sorted(@expenses.select { |expense| expense.amount_in_kopecks == max_amount })
    end

    private

    def sorted(expenses)
      # Масиви порівнюються поелементно: спершу дата, при рівності - id
      expenses.sort_by { |expense| [expense.date, expense.id] }
    end

    # Новий id = найбільший наявний + 1. Не "кількість + 1", бо після
    # видалення кількість зменшується і id міг би повторитися
    def next_id
      return 1 if empty?

      @expenses.map { |expense| expense.id }.max + 1
    end

    # Спершу зберігаємо новий список у файл, і лише після успіху замінюємо список у пам'яті.
    # Якщо файл не записався - JsonFile викине FileError, а @expenses залишиться старим.
    # (Старий масив ми не змінюємо: @expenses + [...] і select створюють нові масиви.)
    def save_changes(new_expenses)
      JsonFile.write_array(@file_path, new_expenses.map { |expense| expense.to_h })
      @expenses = new_expenses
    end

    def load_expenses
      begin
        records = JsonFile.read_array(@file_path)
      rescue MissingFileError
        @new_file = true
        return []
      end

      expenses = []
      records.each_with_index do |record, index|
        begin
          expenses << Expense.from_hash(record)
        rescue ValidationError => e
          raise DataError, "у файлі '#{@file_path}' некоректний запис №#{index + 1}: #{e.message}"
        end
      end

      check_unique_ids(expenses)
      expenses
    end

    def check_unique_ids(expenses)
      ids = expenses.map { |expense| expense.id }
      duplicate = ids.find { |id| ids.count(id) > 1 }
      return if duplicate.nil?

      raise DataError, "у файлі '#{@file_path}' id #{duplicate} повторюється"
    end
  end
end
