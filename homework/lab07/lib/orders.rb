# Обробка замовлень інтернет-магазину: фільтрація, знижки, обробка, статистика.
#
# Замовлення - це хеш:
#   { id: 1, customer: "Anna", amount: 120_000, status: "paid", category: "books" }
# amount - сума в копійках (цілі числа, без Float), 120_000 = 1200.00 грн.
#
# Тут використано три види "шматків коду, які можна передати":
#   Block  - код у { } або do...end при виклику методу, метод викликає його через yield;
#   Proc   - блок, збережений у змінну/константу: Proc.new { |x| ... }, виклик proc.call(x);
#   Lambda - "суворий" Proc: lambda { |x| ... } або ->(x) { ... }, виклик lambda.call(x).
#
# Методи нічого не змінюють у вхідних даних: select, map і merge створюють нові
# масиви та хеші, а старі залишаються як були.
module OrderProcessing
  STATUSES = %w[paid pending cancelled].freeze
  CATEGORIES = %w[books electronics clothing].freeze

  # Межа для знижки на великі замовлення: 1000 грн у копійках
  BIG_ORDER_LIMIT = 100_000

  # ---------- 1. Фільтрація (Block) ----------

  # Повертає замовлення, для яких блок повернув true.
  # Сама умова не записана в методі - її передають блоком при виклику:
  #   filter_orders(orders) { |order| order[:status] == "paid" }
  def self.filter_orders(orders)
    raise ArgumentError, 'filter_orders потребує блок з умовою' unless block_given?

    orders.select { |order| yield(order) }
  end

  # ---------- 2. Знижки (Lambda) ----------

  # Створює правило знижки. Правило - це лямбда, яка для замовлення повертає
  # відсоток знижки: percent, якщо умова виконується, інакше 0.
  # Один метод для всіх трьох правил - щоб не повторювати ту саму логіку тричі.
  # condition - теж лямбда: приймає замовлення, повертає true або false.
  def self.discount_rule(percent, condition)
    ->(order) { condition.call(order) ? percent : 0 }
  end

  # 10% для замовлень понад 1000 грн
  BIG_ORDER_DISCOUNT = discount_rule(10, ->(order) { order[:amount] > BIG_ORDER_LIMIT })

  # 5% для категорії books
  BOOKS_DISCOUNT = discount_rule(5, ->(order) { order[:category] == 'books' })

  # 15% для категорії electronics
  ELECTRONICS_DISCOUNT = discount_rule(15, ->(order) { order[:category] == 'electronics' })

  # Застосовує правило і повертає НОВЕ замовлення (копію) з новою сумою.
  # merge не змінює order, а створює новий хеш, тому вхідні дані залишаються цілими.
  # Знижка в копійках округлюється вниз: 5% від 33_333 коп. = 1_666 коп.
  def self.apply_discount(order, rule)
    percent = rule.call(order)
    discount = order[:amount] * percent / 100

    order.merge(
      amount: order[:amount] - discount,
      original_amount: order[:amount],
      discount_percent: percent
    )
  end

  # ---------- 3. Обробка замовлень (Proc) ----------

  # Виконує операцію (Proc) для кожного замовлення і повертає масив результатів.
  # Що саме робити - вирішує той, хто передає operation.
  def self.process_orders(orders, operation)
    raise ArgumentError, 'operation має бути Proc або lambda' unless operation.is_a?(Proc)

    orders.map { |order| operation.call(order) }
  end

  # Операція: текстовий опис замовлення
  DESCRIBE = Proc.new do |order|
    text = "##{order[:id]} #{order[:customer].ljust(8)} #{order[:category].ljust(12)} " \
           "#{order[:status].ljust(10)} #{money(order[:amount]).rjust(13)}"

    # якщо замовлення вже зі знижкою - дописуємо, яка була сума
    if order[:discount_percent] && order[:discount_percent] > 0
      text += "  (-#{order[:discount_percent]}% від #{money(order[:original_amount])})"
    end
    text
  end

  # Операція: вивести опис на екран. Використовує DESCRIBE, а не повторює його код
  PRINT = Proc.new { |order| puts DESCRIBE.call(order) }

  # ---------- 4. Статистика (map, select, reduce) ----------

  def self.statistics(orders)
    # оплачені беремо тим самим filter_orders, а не окремим select з тією ж умовою
    paid = filter_orders(orders) { |order| order[:status] == 'paid' }

    paid_amounts = paid.map { |order| order[:amount] }
    paid_total = paid_amounts.reduce(0) { |sum, amount| sum + amount }

    # середня сума в копійках, округлена до цілої копійки; без оплачених - 0
    paid_average = paid.empty? ? 0 : (paid_total.to_f / paid.size).round

    {
      total_count: orders.size,
      paid_count: paid.size,
      paid_total: paid_total,
      paid_average: paid_average
    }
  end

  # 120_050 копійок -> "1200.50 грн"
  def self.money(kopecks)
    "#{kopecks / 100}.#{(kopecks % 100).to_s.rjust(2, '0')} грн"
  end
end
