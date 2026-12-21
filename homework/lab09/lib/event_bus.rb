# Шина подій (EventBus): підписка, фільтри, middleware, обробка помилок, статистика.
#
# Шлях однієї події в publish(event, payload):
#   1. фільтри події (add_filter)  - хоч один повернув false -> подія відхилена;
#   2. middleware (use) по черзі   - кожен може змінити payload, передати далі
#                                    або зупинити обробку;
#   3. підписники (subscribe)      - викликаються в порядку реєстрації;
#                                    помилка одного не зупиняє інших.
#
# Block, Proc, Lambda і Closure:
#   - обробник підписки та обробник помилок передаються блоком (&block)
#     і зберігаються як Proc;
#   - фільтри і middleware - Proc або Lambda;
#   - create_rate_limiter повертає лямбду із замиканням (лічильник живе всередині неї).
class EventBus
  def initialize
    @subscribers = {}    # подія => [{ id:, handler: }, ...] у порядку реєстрації
    @filters = {}        # подія => [предикат, ...]
    @middlewares = []    # спільні для всіх подій, у порядку реєстрації
    @error_handlers = []
    @next_id = 1

    # Журнали для статистики: що сталося з кожною подією і з кожним викликом обробника
    @event_log = []      # { event:, status: :delivered / :rejected / :stopped / :failed }
    @call_log = []       # { event:, subscriber_id:, success: true / false }
  end

  # ---------- 5. Замикання ----------

  # Повертає лямбду-фільтр, яка пропускає не більше limit публікацій.
  # count - локальна змінна методу. Метод завершився, а лямбда її "пам'ятає"
  # і змінює при кожному виклику: це і є замикання. Глобальна змінна не потрібна,
  # а в кожного обмежувача свій лічильник.
  def self.create_rate_limiter(limit)
    unless limit.is_a?(Integer) && limit >= 0
      raise ArgumentError, "limit має бути цілим числом >= 0 (отримано: #{limit.inspect})"
    end

    count = 0
    lambda do |_payload|
      count += 1
      count <= limit
    end
  end

  # ---------- 1. Підписка ----------

  # Реєструє обробник (блок) для події і повертає його унікальний ID
  def subscribe(event, &block)
    raise ArgumentError, 'subscribe потребує блок-обробник' if block.nil?

    id = @next_id
    @next_id += 1
    list_for(@subscribers, event) << { id: id, handler: block }
    id
  end

  # Видаляє обробник. Повертає true, якщо такий був, і false, якщо ні
  def unsubscribe(event, id)
    list = list_for(@subscribers, event)
    size_before = list.size
    list.reject! { |subscriber| subscriber[:id] == id }
    list.size < size_before
  end

  # Публікує подію. Повертає, що з нею сталося:
  # :delivered - дійшла до підписників, :rejected - відхилена фільтром,
  # :stopped - зупинена middleware, :failed - помилка в самому middleware.
  def publish(event, payload)
    key = event_key(event)

    unless passes_filters?(key, payload)
      return log_event(key, :rejected)
    end

    delivered = false
    final_step = lambda do |data|
      deliver(key, data)
      delivered = true # замикання: лямбда змінює локальну змінну publish
    end

    begin
      build_chain(final_step).call(payload)
    rescue StandardError => e
      # помилка в middleware: підписника немає, тому id = nil
      report_error(key, e, nil)
      return log_event(key, :failed)
    end

    log_event(key, delivered ? :delivered : :stopped)
  end

  # ---------- 2. Middleware ----------

  # Middleware - Proc або Lambda з двома параметрами: (payload, next_handler).
  # Щоб передати подію далі, він викликає next_handler.call(payload) - з тим самим
  # або зміненим payload. Якщо не викликає - обробка зупиняється.
  def use(middleware)
    check_callable(middleware, 'middleware')
    @middlewares << middleware
    self
  end

  # ---------- 3. Фільтрація ----------

  def add_filter(event, predicate)
    check_callable(predicate, 'фільтр')
    list_for(@filters, event) << predicate
    self
  end

  # ---------- 4. Обробка помилок ----------

  # Блок отримує (назва події, помилка, ID підписника)
  def on_error(&block)
    raise ArgumentError, 'on_error потребує блок' if block.nil?

    @error_handlers << block
    self
  end

  # ---------- 6. Статистика (Enumerable) ----------

  def stats
    {
      published: @event_log.size,
      delivered: count_events(:delivered),
      rejected: count_events(:rejected),
      stopped: count_events(:stopped),
      successful_calls: @call_log.count { |call| call[:success] },
      errors: @call_log.count { |call| !call[:success] } + count_events(:failed),
      # скільки разів публікували кожну подію: { order_created: 3, ... }
      by_event: @event_log.map { |entry| entry[:event] }.tally
    }
  end

  private

  # Назва події - символ: "order_created" і :order_created - та сама подія
  def event_key(event)
    unless (event.is_a?(Symbol) || event.is_a?(String)) && !event.to_s.strip.empty?
      raise ArgumentError, "назва події має бути непорожнім рядком або символом (отримано: #{event.inspect})"
    end

    event.to_sym
  end

  # Список (підписників або фільтрів) для події; створює порожній, якщо його ще немає.
  # Один метод для обох хешів - щоб не повторювати той самий код
  def list_for(hash, event)
    key = event_key(event)
    hash[key] = [] unless hash.key?(key)
    hash[key]
  end

  def check_callable(object, name)
    raise ArgumentError, "#{name} має бути Proc або Lambda" unless object.is_a?(Proc)
  end

  # all? зупиняється на першому false: решта фільтрів (зокрема rate limiter)
  # для вже відхиленої події не викликаються і не витрачають свій ліміт
  def passes_filters?(key, payload)
    list_for(@filters, key).all? { |predicate| predicate.call(payload) }
  end

  # Будує ланцюжок middleware навколо final_step.
  # Ідемо з кінця: останній middleware загортає final_step, передостанній - його і т. д.
  # Тому викликатися вони будуть у порядку реєстрації: перший, другий, ..., підписники.
  def build_chain(final_step)
    @middlewares.reverse.reduce(final_step) do |next_handler, middleware|
      ->(data) { middleware.call(data, next_handler) }
    end
  end

  # Викликає всіх підписників по черзі. Помилка одного не зупиняє інших.
  # dup - копія списку: якщо обробник відпишеться під час publish, цикл не зламається
  def deliver(key, data)
    list_for(@subscribers, key).dup.each do |subscriber|
      begin
        subscriber[:handler].call(data)
        @call_log << { event: key, subscriber_id: subscriber[:id], success: true }
      rescue StandardError => e
        @call_log << { event: key, subscriber_id: subscriber[:id], success: false }
        report_error(key, e, subscriber[:id])
      end
    end
  end

  def report_error(key, error, subscriber_id)
    if @error_handlers.empty?
      # якщо on_error не задано - просто попереджаємо в stderr
      who = subscriber_id ? "підписнику ##{subscriber_id}" : 'middleware'
      warn "Помилка в #{who} події #{key}: #{error.message}"
    else
      @error_handlers.each { |handler| handler.call(key, error, subscriber_id) }
    end
  end

  def log_event(key, status)
    @event_log << { event: key, status: status }
    status
  end

  def count_events(status)
    @event_log.count { |entry| entry[:status] == status }
  end
end
