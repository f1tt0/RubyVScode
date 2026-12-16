# ExpenseTracker - облік витрат з імпортом з JSON і статистикою
# Запуск: ruby main.rb
#
# Код у lib/ лише повертає дані або викидає винятки.
# Повідомлення про помилку запуску і exit робить тільки цей файл.
# Коди завершення: 0 - успіх, 2 - некоректні дані у файлі, 3 - файл не вдалося прочитати.

require_relative 'lib/tracker'
require_relative 'lib/menu'

# Файл даних лежить поруч із програмою, незалежно від того, з якої папки її запустили
DATA_FILE = File.expand_path('data/expenses.json', __dir__)

begin
  tracker = ExpenseTracker::Tracker.new(DATA_FILE)
rescue ExpenseTracker::DataError => e
  # Порожній, пошкоджений файл або некоректні записи: не перезаписуємо його, а завершуємо роботу
  warn "Помилка даних: #{e.message}"
  warn 'Файл не змінено. Виправте його або перенесіть в інше місце і запустіть програму знову.'
  exit 2
rescue ExpenseTracker::FileError => e
  warn "Помилка читання: #{e.message}"
  exit 3
end

begin
  ExpenseTracker::Menu.new(tracker).run
rescue Interrupt
  # Ctrl+C не повинен "ламати" програму. Усі зміни вже збережено після кожної дії
  puts
  puts 'Програму перервано. До побачення!'
end
