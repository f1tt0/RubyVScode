# Гра «Морський бій»
# Запуск: ruby main.rb

require_relative 'lib/menu'

begin
  SeaBattle::Menu.new.run
rescue Interrupt
  # Ctrl+C не повинен "ламати" програму
  puts
  puts "Програму перервано. До побачення!"
end
