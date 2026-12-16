require 'json'
require 'fileutils'
require_relative 'errors'

module ExpenseTracker
  # Читання та запис JSON-файлів з масивом записів.
  # Тут лише робота з файлом і форматом JSON; чи правильні самі записи - перевіряє Expense.
  module JsonFile
    # Повертає масив з файла.
    # Не вдалося прочитати - FileError (MissingFileError, якщо файла немає),
    # прочитали, але вміст не масив JSON - DataError
    def self.read_array(path)
      begin
        # "bom|utf-8" - якщо файл збережено в Блокноті з BOM, Ruby його прибере
        text = File.read(path, encoding: 'bom|utf-8')
      rescue Errno::ENOENT
        raise MissingFileError, "файл '#{path}' не знайдено"
      rescue SystemCallError, IOError => e
        raise FileError, "не вдалося прочитати файл '#{path}': #{e.message}"
      end

      raise DataError, "файл '#{path}' не в кодуванні UTF-8" unless text.valid_encoding?
      raise DataError, "файл '#{path}' порожній (це не JSON)" if text.strip.empty?

      begin
        data = JSON.parse(text)
      rescue JSON::ParserError => e
        raise DataError, "файл '#{path}' містить пошкоджений JSON: #{e.message}"
      end

      # Синтаксично правильний JSON - ще не правильні дані: {} або 5 нам не підходять
      unless data.is_a?(Array)
        raise DataError, "у файлі '#{path}' має бути масив записів [...]"
      end

      data
    end

    # Записує масив у файл.
    # File.write спершу очищає файл, тому пишемо в тимчасовий файл, а потім
    # перейменовуємо його. Якщо запис зламається посередині - старий файл залишиться цілим.
    def self.write_array(path, data)
      FileUtils.mkdir_p(File.dirname(path))
      temp_path = "#{path}.tmp"
      File.write(temp_path, JSON.pretty_generate(data))
      File.rename(temp_path, path)
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося зберегти файл '#{path}': #{e.message}"
    end
  end
end
