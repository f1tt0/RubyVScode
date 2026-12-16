require 'date'
require_relative 'errors'

module ExpenseTracker
  # Одна витрата.
  # Поля можна лише читати (attr_reader): змінити запис після створення не можна,
  # тому некоректний стан у ньому з'явитися не може - усе перевіряється в initialize.
  class Expense
    CATEGORIES = %w[food transport study entertainment other].freeze
    MAX_DESCRIPTION_LENGTH = 200
    FIELDS = %w[id date amount_in_kopecks category description].freeze

    # Формат YYYY-MM-DD. \A і \z - початок і кінець всього значення
    DATE_FORMAT = /\A(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})\z/

    attr_reader :id, :date, :amount_in_kopecks, :category, :description

    def initialize(id:, date:, amount_in_kopecks:, category:, description:)
      @id = Expense.check_id(id)
      @date = Expense.check_date(date)
      @amount_in_kopecks = Expense.check_amount(amount_in_kopecks)
      @category = Expense.check_category(category)
      @description = Expense.check_description(description)
    end

    # Створює витрату з хеша, прочитаного з JSON (ключі в JSON - рядки, не символи).
    # new_id використовується під час імпорту: тоді id з файла не потрібен,
    # бо програма видає власний.
    def self.from_hash(record, new_id = nil)
      raise ValidationError, "запис має бути об'єктом JSON {...}" unless record.is_a?(Hash)

      FIELDS.each do |field|
        next if field == 'id' && new_id

        raise ValidationError, "немає поля '#{field}'" unless record.key?(field)
      end

      Expense.new(
        id: new_id || record['id'],
        date: record['date'],
        amount_in_kopecks: record['amount_in_kopecks'],
        category: record['category'],
        description: record['description']
      )
    end

    # Хеш для збереження в JSON
    def to_h
      {
        'id' => @id,
        'date' => @date,
        'amount_in_kopecks' => @amount_in_kopecks,
        'category' => @category,
        'description' => @description
      }
    end

    # --- Перевірки окремих полів ---
    # Кожна повертає коректне значення або викидає ValidationError.
    # Їх використовує і initialize, і меню (щоб перевіряти введення користувача).
    # value.inspect показує значення так, як воно записане в коді: "5" і 5 видно по-різному.

    def self.check_id(value)
      unless value.is_a?(Integer) && value.positive?
        raise ValidationError, "id має бути додатним цілим числом (отримано: #{value.inspect})"
      end

      value
    end

    def self.check_date(value)
      match = value.is_a?(String) && DATE_FORMAT.match(value)

      unless match
        raise ValidationError, "дата має бути у форматі YYYY-MM-DD (отримано: #{value.inspect})"
      end

      # Формат правильний, але чи існує така дата? 2026-02-30 - ні.
      unless Date.valid_date?(match[:year].to_i, match[:month].to_i, match[:day].to_i)
        raise ValidationError, "дати #{value} не існує в календарі"
      end

      value
    end

    def self.check_amount(value)
      # Float (125.5) і рядок ("12550") не приймаємо - лише ціле число копійок
      unless value.is_a?(Integer) && value.positive?
        raise ValidationError,
              "сума має бути додатним цілим числом копійок (отримано: #{value.inspect})"
      end

      value
    end

    def self.check_category(value)
      unless CATEGORIES.include?(value)
        raise ValidationError,
              "категорія має бути однією з: #{CATEGORIES.join(', ')} (отримано: #{value.inspect})"
      end

      value
    end

    def self.check_description(value)
      raise ValidationError, 'опис має бути текстом' unless value.is_a?(String)
      raise ValidationError, 'опис містить некоректні символи' unless value.valid_encoding?

      text = value.strip
      raise ValidationError, 'опис не може бути порожнім' if text.empty?

      if text.length > MAX_DESCRIPTION_LENGTH
        raise ValidationError,
              "опис задовгий: #{text.length} символів, максимум #{MAX_DESCRIPTION_LENGTH}"
      end

      text
    end
  end
end
