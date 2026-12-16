# Власні класи помилок програми
module ExpenseTracker
  # Базова помилка програми. Наслідуємось від StandardError, а не від Exception
  class Error < StandardError; end

  # Не вдалося прочитати або записати файл (немає прав, це папка, диск...)
  class FileError < Error; end

  # Файла немає. Окремий випадок FileError, бо для файла даних
  # відсутність - не помилка, а просто перший запуск
  class MissingFileError < FileError; end

  # Файл прочитано, але вміст неправильний: порожній, битий JSON,
  # не масив, некоректні записи, повторювані id
  class DataError < Error; end

  # Некоректне значення одного поля: погана дата, сума, категорія, опис...
  class ValidationError < Error; end

  # Користувач скасував дію (ввів порожній рядок). Це не помилка, а сигнал меню,
  # тому клас не наслідується від Error
  class InputCancelled < StandardError; end
end
