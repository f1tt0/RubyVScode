# Лабораторна робота 7: обробка замовлень інтернет-магазину
# Block, Proc і Lambda. Запуск: ruby main.rb

require_relative 'lib/orders'

# Початкові дані. freeze забороняє їх змінювати: якщо якийсь метод спробує
# змінити замовлення чи масив, Ruby викине FrozenError.
# Так перевіряємо вимогу "не змінювати початкові дані".
ORDERS = [
  { id: 1, customer: 'Anna',   amount: 120_000, status: 'paid',      category: 'electronics' },
  { id: 2, customer: 'Ivan',   amount: 45_050,  status: 'pending',   category: 'books' },
  { id: 3, customer: 'Maria',  amount: 250_000, status: 'paid',      category: 'clothing' },
  { id: 4, customer: 'Oleg',   amount: 80_000,  status: 'cancelled', category: 'electronics' },
  { id: 5, customer: 'Olena',  amount: 32_000,  status: 'paid',      category: 'books' },
  { id: 6, customer: 'Petro',  amount: 150_000, status: 'paid',      category: 'books' },
  { id: 7, customer: 'Sofia',  amount: 99_900,  status: 'pending',   category: 'electronics' }
].map { |order| order.freeze }.freeze

def section(title)
  puts
  puts "=== #{title} ==="
end

section 'Усі замовлення'
OrderProcessing.process_orders(ORDERS, OrderProcessing::PRINT)

# ---------- 1. Фільтрація: умова передається блоком ----------

section 'Фільтр: оплачені (блок { status == "paid" })'
paid = OrderProcessing.filter_orders(ORDERS) { |order| order[:status] == 'paid' }
OrderProcessing.process_orders(paid, OrderProcessing::PRINT)

section 'Фільтр: electronics дорожче 1000 грн (блок з двома умовами)'
expensive_electronics = OrderProcessing.filter_orders(ORDERS) do |order|
  order[:category] == 'electronics' && order[:amount] > OrderProcessing::BIG_ORDER_LIMIT
end
OrderProcessing.process_orders(expensive_electronics, OrderProcessing::PRINT)

section 'Фільтр: замовлення клієнтів на літеру O'
o_customers = OrderProcessing.filter_orders(ORDERS) { |order| order[:customer].start_with?('O') }
OrderProcessing.process_orders(o_customers, OrderProcessing::PRINT)

# ---------- 2. Знижки: правила - лямбди ----------

rules = {
  '10% для замовлень понад 1000 грн' => OrderProcessing::BIG_ORDER_DISCOUNT,
  '5% для books' => OrderProcessing::BOOKS_DISCOUNT,
  '15% для electronics' => OrderProcessing::ELECTRONICS_DISCOUNT
}

rules.each do |title, rule|
  section "Знижка: #{title}"
  # одна й та сама apply_discount працює з будь-яким правилом
  discounted = ORDERS.map { |order| OrderProcessing.apply_discount(order, rule) }
  OrderProcessing.process_orders(discounted, OrderProcessing::PRINT)
end

# ---------- 3. Обробка: Proc як операція ----------

section 'Обробка: короткі описи (process_orders з власним Proc)'
short_description = Proc.new { |order| "#{order[:customer]} - #{OrderProcessing.money(order[:amount])}" }
descriptions = OrderProcessing.process_orders(ORDERS, short_description)
puts descriptions.join('; ')

section 'Обробка: лямбда теж підходить як операція'
ids = OrderProcessing.process_orders(ORDERS, ->(order) { order[:id] })
puts "id замовлень: #{ids.join(', ')}"

# ---------- 4. Статистика ----------

def print_statistics(stats)
  puts "Усього замовлень:          #{stats[:total_count]}"
  puts "Оплачених:                 #{stats[:paid_count]}"
  puts "Сума оплачених:            #{OrderProcessing.money(stats[:paid_total])}"
  puts "Середня сума оплаченого:   #{OrderProcessing.money(stats[:paid_average])}"
end

section 'Статистика'
print_statistics(OrderProcessing.statistics(ORDERS))

section 'Статистика без замовлень (порожній список)'
print_statistics(OrderProcessing.statistics([]))

# ---------- Різниця Proc і Lambda ----------

section 'Різниця Proc і Lambda: кількість аргументів'
proc_example = Proc.new { |a, b| "a=#{a.inspect}, b=#{b.inspect}" }
lambda_example = ->(a, b) { "a=#{a.inspect}, b=#{b.inspect}" }

puts "Proc з одним аргументом:   #{proc_example.call(1)}  (відсутній параметр стає nil)"
begin
  lambda_example.call(1)
rescue ArgumentError => e
  puts "Lambda з одним аргументом: ArgumentError - #{e.message}"
end
puts 'Тому правила знижок - лямбди: правило з неправильними аргументами одразу дасть помилку.'

# ---------- Перевірка: початкові дані не змінились ----------

section 'Перевірка початкових даних'
puts "Сума замовлення #1 у ORDERS: #{OrderProcessing.money(ORDERS.first[:amount])} (без знижки)"
puts "ORDERS заморожений: #{ORDERS.frozen?}, кожне замовлення заморожене: " \
     "#{ORDERS.all? { |order| order.frozen? }}"
