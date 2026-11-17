# frozen_string_literal: true

require_relative 'lib/inventory'

path = ARGV[0] || File.join(__dir__, 'data', 'products.json')

begin
  products = Inventory.load(path)
  total_kopecks = Inventory.total(products)
  puts format('%.2f грн', total_kopecks / 100.0)
rescue Inventory::ReadError => e
  warn "Помилка читання: #{e.message}"
  exit 3
rescue Inventory::DataError => e
  warn "Помилка даних: #{e.message}"
  exit 2
end