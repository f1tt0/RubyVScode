# Лабораторна робота 9: система обробки подій EventBus
# Block, Proc, Lambda і Closure. Запуск: ruby main.rb

require_relative 'lib/event_bus'

def section(title)
  puts
  puts "=== #{title} ==="
end

bus = EventBus.new

# ---------- 4. Обробник помилок (блок) ----------

bus.on_error do |event, error, subscriber_id|
  who = subscriber_id ? "підписник ##{subscriber_id}" : 'middleware'
  puts "  [помилка] подія #{event}, #{who}: #{error.class}: #{error.message}"
end

# ---------- 2. Middleware: виконуються в порядку реєстрації ----------

# 1) Логер: нічого не змінює, просто передає далі (Proc)
logger = Proc.new do |payload, next_handler|
  puts "  [middleware 1: логер] отримано #{payload.inspect}"
  next_handler.call(payload)
end

# 2) Перевірка: зупиняє подію з позначкою test, далі не передає (Lambda)
stop_tests = lambda do |payload, next_handler|
  if payload[:test]
    puts '  [middleware 2: перевірка] тестова подія - обробку зупинено'
  else
    next_handler.call(payload)
  end
end

# 3) Доповнення: додає поле до payload. merge створює НОВИЙ хеш,
#    тому дані, з якими викликали publish, не змінюються (Lambda)
add_source = lambda do |payload, next_handler|
  puts '  [middleware 3: доповнення] додаю source: "web"'
  next_handler.call(payload.merge(source: 'web'))
end

bus.use(logger).use(stop_tests).use(add_source)

# ---------- 3. Фільтри ----------

# сума замовлення має бути додатною
bus.add_filter(:order_created, ->(payload) { payload[:amount].is_a?(Integer) && payload[:amount] > 0 })

# 5. замикання: не більше 2 реєстрацій за весь час роботи програми
bus.add_filter(:user_registered, EventBus.create_rate_limiter(2))

# ---------- 1. Підписники (блоки) ----------

email_id = bus.subscribe(:order_created) do |order|
  puts "  [підписник: email] лист для #{order[:customer]}: замовлення на #{order[:amount]} грн (#{order[:source]})"
end

bus.subscribe(:order_created) do |order|
  # помилковий обробник: для дорогих замовлень звертається до неіснуючого ключа
  raise KeyError, 'немає поля :warehouse' if order[:amount] > 1000

  puts "  [підписник: склад] резервуємо товари для замовлення ##{order[:id]}"
end

bus.subscribe(:order_created) do |order|
  puts "  [підписник: аналітика] записано замовлення ##{order[:id]}"
end

bus.subscribe('user_registered') do |user| # рядок і символ - та сама подія
  puts "  [підписник: вітання] вітаємо, #{user[:name]}!"
end

# ---------- Публікації ----------

def publish_and_show(bus, event, payload)
  puts
  puts "publish(#{event.inspect}, #{payload.inspect})"
  status = bus.publish(event, payload)
  puts "  -> результат: #{status}"
end

section 'Звичайне замовлення: middleware по черзі, потім усі підписники'
order = { id: 1, customer: 'Anna', amount: 500 }.freeze
publish_and_show(bus, :order_created, order)
puts "Початковий payload не змінився: #{order.inspect}"

section 'Помилка одного підписника не зупиняє інших'
publish_and_show(bus, :order_created, { id: 2, customer: 'Ivan', amount: 2500 })

section 'Фільтр: від\'ємна сума - подію відхилено'
publish_and_show(bus, :order_created, { id: 3, customer: 'Oleg', amount: -10 })

section 'Middleware зупиняє тестову подію'
publish_and_show(bus, :order_created, { id: 4, customer: 'Test', amount: 100, test: true })

section 'Rate limiter (замикання): не більше 2 реєстрацій'
%w[Maria Petro Sofia].each do |name|
  publish_and_show(bus, :user_registered, { name: name })
end

section 'Відписка: email-підписник більше не отримує подій'
puts "unsubscribe(:order_created, #{email_id}) -> #{bus.unsubscribe(:order_created, email_id)}"
puts "повторно -> #{bus.unsubscribe(:order_created, email_id)}"
publish_and_show(bus, :order_created, { id: 5, customer: 'Olena', amount: 300 })

section 'Подія без підписників'
publish_and_show(bus, :payment_failed, { order_id: 5 })

# ---------- 6. Статистика ----------

section 'Статистика'
stats = bus.stats
puts "Опубліковано подій:        #{stats[:published]}"
puts "Доставлено підписникам:    #{stats[:delivered]}"
puts "Відхилено фільтрами:       #{stats[:rejected]}"
puts "Зупинено middleware:       #{stats[:stopped]}"
puts "Успішних викликів:         #{stats[:successful_calls]}"
puts "Помилок:                   #{stats[:errors]}"
puts "За подіями:                #{stats[:by_event].inspect}"

# ---------- Неправильне використання ----------

section 'Неправильне використання API'
[
  -> { bus.subscribe(:order_created) },
  -> { bus.use('не proc') },
  -> { bus.publish('', {}) },
  -> { EventBus.create_rate_limiter(-1) }
].each do |action|
  action.call
rescue ArgumentError => e
  puts "ArgumentError: #{e.message}"
end
