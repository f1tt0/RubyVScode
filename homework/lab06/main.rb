# Аналіз успішності студентів: оцінки зберігаються у CSV-файлі
# Запуск: ruby main.rb                 - журнал data/grades.csv
#         ruby main.rb інший_файл.csv  - журнал з іншого файла
#
# Код у lib/ лише повертає дані або викидає винятки.
# Повідомлення про помилки запуску і exit робить тільки цей файл.
# Коди завершення: 0 - успіх, 2 - некоректні дані у файлі, 3 - файл не вдалося прочитати.

require_relative 'lib/grade_file'
require_relative 'lib/gradebook'
require_relative 'lib/menu'

# Шлях до CSV можна передати аргументом командного рядка.
# Без аргументу - файл поруч із програмою, незалежно від того, з якої папки її запустили.
# Увага: якщо є аргументи, звичайний gets читає рядки з файла-аргументу,
# тому клавіатуру читаємо явно через $stdin.gets.
DATA_FILE = File.expand_path(ARGV.first || File.join(__dir__, 'data', 'grades.csv'))
REPORT_FILE = File.expand_path('report.txt', __dir__)

# Питання "так/ні" до запуску меню. Кінець введення = "ні"
def confirmed?(prompt)
  loop do
    print prompt
    answer = $stdin.gets
    return false if answer.nil?

    answer = answer.strip.downcase
    return true if %w[y yes т так].include?(answer)
    return false if %w[n no н ні].include?(answer)

    puts 'Введіть y (так) або n (ні).'
  end
end

# Помилки йдуть у stderr (warn), решта - у stdout (puts). sync = true виводить stdout
# одразу, без буфера, щоб повідомлення не переплутались місцями
$stdout.sync = true

puts '=== Аналіз успішності студентів ==='

records = []
bad_rows = []

begin
  records, bad_rows = StudentGrades::GradeFile.read(DATA_FILE)
rescue StudentGrades::MissingFileError
  puts "Файл #{DATA_FILE} не знайдено."
  puts 'Журнал порожній, файл буде створено під час першого додавання оцінки.'
rescue StudentGrades::EmptyFileError
  puts "Файл #{DATA_FILE} порожній."
  puts "Журнал порожній, заголовок і дані з'являться у файлі під час першого додавання оцінки."
rescue StudentGrades::DataError => e
  # Конкретніший EmptyFileError стоїть вище, бо він теж DataError
  warn "Помилка даних: #{e.message}"
  warn 'Файл не змінено. Виправте його і запустіть програму знову.'
  exit 2
rescue StudentGrades::FileError => e
  warn "Помилка читання: #{e.message}"
  exit 3
end

# Некоректні рядки: показуємо всі і питаємо, чи працювати без них.
# Якщо так - під час першого збереження змін вони зникнуть з файла, про це попереджаємо.
unless bad_rows.empty?
  warn "У файлі #{DATA_FILE} некоректних рядків: #{bad_rows.size}"
  bad_rows.each { |error| warn "  - #{error}" }
  puts "Коректних оцінок: #{records.size}."
  puts 'Можна працювати без некоректних рядків, але під час першого збереження змін'
  puts '(додавання, редагування чи видалення оцінки) вони будуть видалені з файла.'

  unless confirmed?('Продовжити без них? (y/n): ')
    warn 'Роботу завершено, файл не змінено. Виправте рядки і запустіть програму знову.'
    exit 2
  end
end

puts "Завантажено оцінок: #{records.size}." unless records.empty?

gradebook = StudentGrades::Gradebook.new(DATA_FILE, records)

begin
  StudentGrades::Menu.new(gradebook, REPORT_FILE).run
rescue Interrupt
  # Ctrl+C не повинен "ламати" програму. Усі зміни вже збережено після кожної дії
  puts
  puts 'Програму перервано. До побачення!'
end
