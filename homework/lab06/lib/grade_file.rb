require 'csv'
require 'fileutils'
require_relative 'grade_record'
require_relative 'errors'

module StudentGrades
  # Читання і запис CSV-файла з оцінками.
  # Формат: перший рядок - заголовок name,subject,grade, далі по одній оцінці в рядку.
  module GradeFile
    HEADERS = %w[name subject grade].freeze

    # Повертає [записи, помилки]:
    #   записи  - масив коректних GradeRecord;
    #   помилки - масив текстів про некоректні рядки (з номером рядка у файлі).
    # Некоректний рядок не зупиняє читання - решту файла все одно читаємо,
    # а що з ним робити, вирішує точка запуску (main.rb).
    # Викидає MissingFileError / FileError, якщо файл не прочитати,
    # EmptyFileError / DataError, якщо файл не можна розібрати як таблицю оцінок.
    def self.read(path)
      text = read_text(path)
      raise EmptyFileError, "файл '#{path}' порожній" if text.strip.empty?

      records = []
      errors = []
      csv = CSV.new(text, headers: true)

      begin
        csv.each do |row|
          # порожні рядки у файлі пропускаємо (у них усі поля nil)
          next if row.fields.compact.empty?

          check_headers(csv.headers, path) # заголовок відомий після першого рядка
          line = csv.lineno                # номер рядка у файлі, рахуючи заголовок

          begin
            check_field_count(row)
            records << GradeRecord.from_csv_row(row)
          rescue ValidationError => e
            errors << "рядок #{line}: #{e.message}"
          end
        end
      rescue CSV::MalformedCSVError => e
        raise DataError, "файл '#{path}' містить пошкоджений CSV: #{e.message}"
      end

      # Файл лише із заголовком: рядків не було, тому перевіряємо заголовок тут
      check_headers(csv.headers, path)
      [records, errors]
    end

    # Записує всі оцінки у файл.
    # Спершу в тимчасовий файл, потім перейменовуємо: якщо запис зламається
    # посередині - старий файл залишиться цілим.
    def self.write(path, records)
      FileUtils.mkdir_p(File.dirname(path))
      temp_path = "#{path}.tmp"

      # CSV сам поставить лапки, якщо в значенні є кома
      CSV.open(temp_path, 'w', encoding: 'UTF-8') do |csv|
        csv << HEADERS
        records.each { |record| csv << record.to_csv_row }
      end

      File.rename(temp_path, path)
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося зберегти файл '#{path}': #{e.message}"
    end

    def self.read_text(path)
      # "bom|utf-8" - якщо файл збережено з BOM (Excel, Блокнот), Ruby його прибере
      text = File.read(path, encoding: 'bom|utf-8')
    rescue Errno::ENOENT
      raise MissingFileError, "файл '#{path}' не знайдено"
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося прочитати файл '#{path}': #{e.message}"
    else
      raise DataError, "файл '#{path}' не в кодуванні UTF-8" unless text.valid_encoding?

      text
    end

    # Потрібні колонки name, subject, grade (порядок не важливий, зайві колонки дозволені)
    def self.check_headers(headers, path)
      missing = HEADERS.select { |header| !headers.include?(header) }
      return if missing.empty?

      raise DataError,
            "у файлі '#{path}' немає колонок: #{missing.join(', ')}. " \
            "Перший рядок має бути заголовком: #{HEADERS.join(',')}"
    end

    # Значень у рядку не може бути більше, ніж колонок у заголовку.
    # Так ловимо, наприклад, дробову оцінку з комою без лапок: "Ivan,Math,85,5"
    # (CSV бачить чотири значення, а не оцінку 85,5)
    def self.check_field_count(row)
      return if row.fields.size <= row.headers.compact.size

      raise ValidationError, "забагато значень (#{row.fields.size}), очікується #{HEADERS.size}"
    end

    private_class_method :read_text, :check_headers, :check_field_count
  end
end
