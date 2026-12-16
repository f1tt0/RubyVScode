# Власні класи помилок програми
module StudentGrades
  # Базова помилка програми. Наслідуємось від StandardError, а не від Exception
  class Error < StandardError; end

  # Не вдалося прочитати або записати файл (немає прав, на місці файла папка...)
  class FileError < Error; end

  # Файла немає. Окремий випадок FileError: для журналу оцінок це не аварія,
  # а просто порожній журнал, файл створиться під час першого збереження
  class MissingFileError < FileError; end

  # Файл прочитано, але вміст неправильний: битий CSV, немає потрібних колонок
  class DataError < Error; end

  # Файл порожній (0 байт або лише пробіли). Окремий випадок DataError:
  # втрачати в ньому нічого, тому програма може почати з порожнього журналу
  class EmptyFileError < DataError; end

  # Некоректне значення одного поля: ім'я, предмет або оцінка
  class ValidationError < Error; end

  # Користувач скасував дію (ввів порожній рядок). Це не помилка, а сигнал меню,
  # тому клас не наслідується від Error
  class InputCancelled < StandardError; end
end
