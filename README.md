# Лабораторні роботи з Ruby

**Дисципліна:** Стек технологій програмування  
**Студент:** Мірошніченко Олександр  
**Група:** КС-31  
**Навчальний рік:** 2026–2027  
**Мова програмування:** Ruby

## 📖 Про репозиторій

Цей репозиторій містить лабораторні та практичні роботи, виконані в межах дисципліни «Стек технологій програмування».

Кожна робота розміщується в окремій директорії. Репозиторій оновлюється протягом семестру.

## 📋 Прогрес виконання

| № | Назва роботи | Статус | Посилання |
|---|---|---|---|
| 1 | Основи Ruby | ✅ Виконано | [lab01](./homework/lab01) |
| 2 | Умовні конструкції та цикли | ✅ Виконано | [lab02](./homework/lab02) |
| 3 | Гра «Судоку» | ✅ Виконано | [lab03](./homework/lab03) |
| 4 | Гра «Морський бій» | ✅ Виконано | [lab04](./homework/lab04) |
| 5 | ExpenseTracker: облік витрат | ✅ Виконано | [lab05](./homework/lab05) |
| 6 | Аналіз успішності студентів (CSV) | ✅ Виконано | [lab06](./homework/lab06) |
| 7 | Обробка замовлень: Block, Proc, Lambda | ✅ Виконано | [lab07](./homework/lab07) |
| 8 | Валідація користувачів: Lambda та замикання | ✅ Виконано | [lab08](./homework/lab08) |
| 9 | EventBus: події, middleware, замикання | ✅ Виконано | [lab09](./homework/lab09) |

### Позначення статусів

- ⬜ **Не розпочато** — робота ще не виконувалася.
- 🚧 **У процесі** — робота виконується.
- ✅ **Виконано** — усі вимоги реалізовано, робота готова до перевірки.
- 🔄 **Потребує доопрацювання** — необхідні виправлення.

## 📁 Структура репозиторію

```text
RubyVScode/
├── README.md
├── homework/
│   ├── lab01/
│   │   ├── words.rb
│   │   ├── guess_number.rb
│   │   └── game_rock_paper_scissors.rb
│   ├── lab02/
│   │   └── main.rb
│   ├── lab03/
│   │   └── main.rb
│   ├── lab04/
│   │   ├── main.rb
│   │   └── lib/
│   │       ├── board.rb
│   │       ├── computer_player.rb
│   │       ├── coordinates.rb
│   │       ├── errors.rb
│   │       ├── game.rb
│   │       ├── menu.rb
│   │       ├── ship.rb
│   │       └── statistics.rb
│   ├── lab05/
│   │   ├── main.rb
│   │   ├── data/
│   │   │   ├── import_example.json
│   │   │   └── import_with_errors.json
│   │   └── lib/
│   │       ├── errors.rb
│   │       ├── expense.rb
│   │       ├── json_file.rb
│   │       ├── menu.rb
│   │       └── tracker.rb
│   ├── lab06/
│   │   ├── main.rb
│   │   ├── data/
│   │   │   ├── grades.csv
│   │   │   └── grades_with_errors.csv
│   │   └── lib/
│   │       ├── errors.rb
│   │       ├── grade_file.rb
│   │       ├── grade_record.rb
│   │       ├── gradebook.rb
│   │       ├── menu.rb
│   │       └── report.rb
│   ├── lab07/
│   │   ├── main.rb
│   │   └── lib/
│   │       └── orders.rb
│   ├── lab08/
│   │   ├── main.rb
│   │   └── lib/
│   │       └── validation.rb
│   └── lab09/
│       ├── main.rb
│       └── lib/
│           └── event_bus.rb
└── kr(variant3)/
    ├── readme.md
    ├── main.rb
    ├── data/
    │   └── products.json
    └── lib/
        └── inventory.rb
```

Кожна лабораторна робота знаходиться в окремій директорії всередині `homework/`.

Контрольна робота (варіант 3) знаходиться в директорії `kr(variant3)/`, її опис і команди запуску — у `kr(variant3)/readme.md`.

## 🚀 Як запустити програму

Переконайтеся, що Ruby встановлено:

```bash
ruby --version
```

Команди запуску для кожної роботи:

| № | Команди |
|---|---|
| 1 | `cd homework/lab01`<br>`ruby words.rb`<br>`ruby guess_number.rb`<br>`ruby game_rock_paper_scissors.rb` |
| 2 | `cd homework/lab02`<br>`ruby main.rb` |
| 3 | `cd homework/lab03`<br>`ruby main.rb` |
| 4 | `cd homework/lab04`<br>`ruby main.rb` |
| 5 | `cd homework/lab05`<br>`ruby main.rb` |
| 6 | `cd homework/lab06`<br>`ruby main.rb`<br>`ruby main.rb data/grades_with_errors.csv` |
| 7 | `cd homework/lab07`<br>`ruby main.rb` |
| 8 | `cd homework/lab08`<br>`ruby main.rb` |
| 9 | `cd homework/lab09`<br>`ruby main.rb` |


## 📚 Опис лабораторних робіт

## Лабораторна робота №1: Основи Ruby

Лабораторна робота складається з трьох завдань.

### Завдання 1. Статистика слів (`homework/lab01/words.rb`)

Користувач вводить рядок тексту. Метод `word_stats(text)`:
- підраховує кількість слів;
- знаходить найдовше слово;
- підраховує кількість унікальних слів (без урахування регістру).

```ruby
# Статистика слів: кількість, найдовше, унікальні
def word_stats(text)
  words = text.split                                           # рядок -> масив слів
  total_words = words.size
  longest_word = words.max_by { |word| word.length }           # слово з найбільшою довжиною
  unique_count = words.map { |word| word.downcase }.uniq.size  # без урахування регістру

  puts "Слів: #{total_words}, найдовше: #{longest_word}, унікальних: #{unique_count}"
end

# перевірка та викликаємо метод
text = "Ruby is fun and ruby is powerful"
word_stats(text)
```

**Результат:**
```text
Слів: 7, найдовше: powerful, унікальних: 5
```

### Завдання 2. Гра «Вгадай число» (`homework/lab01/guess_number.rb`)

Комп'ютер загадує число від 1 до 100, користувач вводить припущення. Програма підказує «більше», «менше» або «вгадано», поки число не буде вгадане.

Розширення:
- рахується кількість спроб;
- гра запускається методом `play_game`.

```ruby
# Гра: Вгадай число
# Комп'ютер загадує число від 1 до 100, користувач вгадує.
# Програма підказує: «більше», «менше» або «вгадано».

class GuessNumber
  MIN = 1
  MAX = 100

  # конструктор: загадуємо число, обнуляємо спроби
  def initialize
    @secret = rand(MIN..MAX)
    @attempts = 0
  end

  # основний метод гри
  def play_game
    puts "Гра «Вгадай число»"
    puts "Я загадав число від #{MIN} до #{MAX}. Спробуй вгадати!"

    loop do
      print "Твоє припущення: "
      input = gets
      break puts("\nГру завершено.") if input.nil?  # кінець вводу -> вихід

      input = input.strip
      # перевірка: тільки цифри і число в межах 1..100
      unless input.match?(/\A\d+\z/) && input.to_i.between?(MIN, MAX)
        puts "Введи ціле число від #{MIN} до #{MAX}."
        next
      end

      guess = input.to_i
      @attempts += 1

      if guess < @secret
        puts "Більше"
      elsif guess > @secret
        puts "Менше"
      else
        puts "Вгадано! Число #{@secret}. Кількість спроб: #{@attempts}"
        break
      end
    end
  end
end

GuessNumber.new.play_game
```

### Завдання 3. Гра «Камінь, ножиці, папір» (`homework/lab01/game_rock_paper_scissors.rb`)

Користувач обирає камінь, ножиці або папір, комп'ютер робить випадковий вибір. Програма визначає результат раунду («Ви перемогли!», «Комп'ютер переміг!» або «Нічия!») і веде рахунок протягом усієї гри:
- кількість перемог користувача;
- кількість перемог комп'ютера;
- кількість нічиїх;
- загальна кількість зіграних раундів.

Після кожного раунду виводиться поточна статистика.

```ruby
# Гра: Камінь, ножиці, папір
# Користувач обирає варіант, комп'ютер — випадково.
# Після кожного раунду виводиться поточна статистика.

class RockPaperScissors
  CHOICES = ["Камінь", "Ножиці", "Папір"].freeze

  # Що перемагає кожен варіант
  BEATS = {
    "Камінь" => "Ножиці",
    "Ножиці" => "Папір",
    "Папір"  => "Камінь"
  }.freeze

  # конструктор: лічильники статистики
  def initialize
    @user_wins = 0
    @computer_wins = 0
    @draws = 0
    @rounds = 0
  end

  # основний метод гри
  def play_game
    puts "Гра «Камінь, ножиці, папір»"

    loop do
      puts "\nОбери: 1 - Камінь, 2 - Ножиці, 3 - Папір, 0 - Вихід"
      print "Твій вибір: "
      input = gets
      break if input.nil?

      input = input.strip
      break if input == "0"

      unless %w[1 2 3].include?(input)
        puts "Невірний вибір, спробуй ще раз."
        next
      end

      user = CHOICES[input.to_i - 1]  # -1, бо індекси з 0
      computer = CHOICES.sample       # випадковий вибір

      puts user
      puts "Вибір комп'ютера: #{computer}"

      play_round(user, computer)
      show_stats
    end

    puts "\nДякую за гру!"
    show_stats
  end

  private

  # визначає переможця раунду
  def play_round(user, computer)
    @rounds += 1

    if user == computer
      @draws += 1
      puts "Нічия!"
    elsif BEATS[user] == computer  # вибір користувача б'є вибір комп'ютера
      @user_wins += 1
      puts "Ви перемогли!"
    else
      @computer_wins += 1
      puts "Комп'ютер переміг!"
    end
  end

  # виводить статистику
  def show_stats
    puts "--- Статистика ---"
    puts "Перемоги користувача: #{@user_wins}"
    puts "Перемоги комп'ютера: #{@computer_wins}"
    puts "Нічиї: #{@draws}"
    puts "Зіграно раундів: #{@rounds}"
  end
end

RockPaperScissors.new.play_game
```

### Запуск

```bash
cd homework/lab01
ruby words.rb
ruby guess_number.rb
ruby game_rock_paper_scissors.rb
```

---

## Лабораторна робота №2: Умовні конструкції та цикли

### Завдання
Реалізувати алгоритм розбиття прямокутного «торта» на рівні за площею шматочки таким чином, щоб кожен шматочок містив рівно одну родзинку (`o` або `о`).

### Реалізація (`homework/lab02/main.rb`)

```ruby
# 1. парсинг торта: визначаємо розміри та координати родзинок
def parse_cake(cake_str)
  rows = cake_str.strip.split("\n").map { |row| row.strip }
  height = rows.size
  width = rows.first.size

  raisins = []
  rows.each_with_index do |row, r|
    row.chars.each_with_index do |char, c|
      raisins << [r, c] if char == 'o' || char == 'о'
    end
  end

  { height: height, width: width, raisins: raisins, n: raisins.size }
end

# 2. допоміжна функція: знаходить усі родзинки всередині прямокутника (r, c, h, w)
def raisins_in_rect(r, c, h, w, raisins)
  raisins.select do |rr, rc|
    rr >= r && rr < r + h && rc >= c && rc < c + w
  end
end

# 3. рекурсивна функція пошуку розрізів (Backtracking)
def cut_rect(r, c, h, w, target_area, raisins)
  area = h * w
  found = raisins_in_rect(r, c, h, w, raisins)
  count = found.size

  # якщо в прямокутнику немає родзинок або площа не ділиться націло = тупик
  return nil if count == 0 || area % target_area != 0

  # якщо рівно 1 родзинка і площа ідеальна = шматок сформовано
  return [[r, c, h, w]] if count == 1 && area == target_area

  # пробуємо різати торт: спочатку горизонтально, якщо не вийшло - вертикально

  # ГОРИЗОНТАЛЬНІ розрізи
  (1...h).each do |h1|
    top = cut_rect(r, c, h1, w, target_area, raisins)
    next unless top
    bottom = cut_rect(r + h1, c, h - h1, w, target_area, raisins)
    next unless bottom
    return top + bottom
  end

  # ВЕРТИКАЛЬНІ розрізи
  (1...w).each do |w1|
    left = cut_rect(r, c, h, w1, target_area, raisins)
    next unless left
    right = cut_rect(r, c + w1, h, w - w1, target_area, raisins)
    next unless right
    return left + right
  end

  nil
end

# 4. головна функція для запуску та формування результату
def solve_cake(cake_str)
  data = parse_cake(cake_str)
  target_area = (data[:height] * data[:width]) / data[:n]

  pieces = cut_rect(0, 0, data[:height], data[:width], target_area, data[:raisins])
  return [] unless pieces

  # перетворюємо знайдені координати у масив рядків торта
  rows = cake_str.strip.split("\n").map { |row| row.strip }
  pieces.map do |pr, pc, ph, pw|
    (0...ph).map do |i|
      rows[pr + i][pc, pw]
    end
  end
end

# для перевірки
cake = "
.о......
......о.
....о...
..о.....
"

p solve_cake(cake)
```

**Результат:**
```text
[[".о......"], ["......о."], ["....о..."], ["..о....."]]
```

### Запуск

```bash
cd homework/lab02
ruby main.rb
```

---

## Лабораторна робота №3: Гра «Судоку»

### Завдання
Розробити консольну гру «Судоку» з полем 4×4, розділеним на чотири блоки 2×2. Частина клітинок містить початкові числа, решту заповнює гравець.

Правила:
- у кожному рядку мають бути числа від 1 до 4 без повторень;
- у кожному стовпці числа не повторюються;
- у кожному блоці 2×2 числа не повторюються;
- початкові числа змінювати заборонено;
- перемога — правильно заповнене все поле.

Програма:
- при кожному запуску генерує нове випадкове поле;
- виводить поле в консоль (`.` — порожня клітинка);
- дозволяє вибрати рядок, стовпець і число;
- перевіряє хід за правилами гри та забороняє змінювати початкові числа;
- повідомляє про некоректне введення;
- перевіряє перемогу після кожного ходу;
- дозволяє достроково завершити гру.

Поле зберігається у двовимірному масиві, логіка розділена на окремі методи. Сторонні бібліотеки не використовуються.

Генерація поля: програма заповнює клітинки по черзі випадковими числами, які не порушують правил (для перевірки використовуються ті самі методи `in_row?`, `in_col?`, `in_block?`). Якщо для якоїсь клітинки не лишилося жодного допустимого числа, заповнення починається спочатку. Після цього `EMPTY_CELLS` (8) випадкових клітинок очищаються. Поле завжди має розв'язок, бо отримане з правильно заповненої сітки; перемога зараховується за будь-яке заповнення без порушень правил.

Додатково реалізовано:
- скасування останнього ходу;
- очищення клітинки, яку заповнив гравець;
- статистику ходів і помилок.

### Команди

| Введення | Дія |
|---|---|
| `рядок стовпець число` | зробити хід, наприклад `1 2 3` |
| `рядок стовпець 0` | очистити клітинку |
| `u` | скасувати останній хід |
| `h` | показати довідку |
| `q` | завершити гру |

### Реалізація (`homework/lab03/main.rb`)

```ruby
# Гра «Судоку» 4x4
# Поле 4x4 поділене на чотири блоки 2x2.
# Порожня клітинка позначається нулем, на екрані виводиться як "."
# Кожна гра починається з нового випадкового поля.

SIZE = 4
BLOCK = 2
EMPTY_CELLS = 8 # скільки клітинок залишити порожніми для гравця

# 1. Створює копію поля, щоб не змінювати початкове поле
def copy_board(board)
  board.map { |row| row.dup }
end

# 2. Виводить поле на екран
def print_board(board)
  puts
  puts "    1 2   3 4"
  puts "  +-----+-----+"
  board.each_with_index do |row, r|
    line = "#{r + 1} | "
    row.each_with_index do |value, c|
      line += value == 0 ? "." : value.to_s
      line += " "
      line += "| " if c == 1
    end
    line += "|"
    puts line
    puts "  +-----+-----+" if r == 1 || r == 3
  end
  puts
end

# 3. Чи є клітинка початковою (її змінювати не можна)
def fixed_cell?(start_board, row, col)
  start_board[row][col] != 0
end

# 4. Чи є число в рядку (крім самої клітинки)
def in_row?(board, row, col, num)
  (0...SIZE).each do |c|
    return true if c != col && board[row][c] == num
  end
  false
end

# 5. Чи є число в стовпці (крім самої клітинки)
def in_col?(board, row, col, num)
  (0...SIZE).each do |r|
    return true if r != row && board[r][col] == num
  end
  false
end

# 6. Чи є число в блоці 2x2 (крім самої клітинки)
def in_block?(board, row, col, num)
  start_row = (row / BLOCK) * BLOCK
  start_col = (col / BLOCK) * BLOCK

  (start_row...start_row + BLOCK).each do |r|
    (start_col...start_col + BLOCK).each do |c|
      next if r == row && c == col
      return true if board[r][c] == num
    end
  end
  false
end

# 7. Повертає числа, які можна поставити в клітинку за правилами
def allowed_numbers(board, row, col)
  (1..SIZE).select do |num|
    !in_row?(board, row, col, num) &&
      !in_col?(board, row, col, num) &&
      !in_block?(board, row, col, num)
  end
end

# 8. Один раз пробує заповнити все поле випадковими числами.
# Іде по клітинках зліва направо, зверху вниз і в кожну ставить
# випадкове число з тих, що підходять за правилами.
# Якщо для клітинки не лишилось жодного числа - повертає nil (глухий кут).
def try_fill_board
  board = Array.new(SIZE) { Array.new(SIZE, 0) }

  (0...SIZE).each do |r|
    (0...SIZE).each do |c|
      options = allowed_numbers(board, r, c)
      return nil if options.empty?

      board[r][c] = options.sample
    end
  end
  board
end

# 9. Генерує повністю заповнене правильне поле.
# Повторює спроби, доки одна не вдасться.
def generate_solution
  loop do
    board = try_fill_board
    return board if board
  end
end

# 10. Робить EMPTY_CELLS випадкових клітинок порожніми
def remove_cells(board)
  cells = []
  (0...SIZE).each do |r|
    (0...SIZE).each do |c|
      cells << [r, c]
    end
  end

  cells.shuffle.first(EMPTY_CELLS).each do |r, c|
    board[r][c] = 0
  end
end

# 11. Створює нове випадкове поле для гри
def generate_board
  board = generate_solution
  remove_cells(board)
  board
end

# 12. Перевіряє хід. Повертає текст помилки або nil, якщо хід правильний
def check_move(start_board, board, row, col, num)
  return "Цю клітинку змінювати не можна - це початкове число." if fixed_cell?(start_board, row, col)
  return nil if num == 0 # 0 - очистити клітинку
  return "Число #{num} вже є в рядку #{row + 1}." if in_row?(board, row, col, num)
  return "Число #{num} вже є в стовпці #{col + 1}." if in_col?(board, row, col, num)
  return "Число #{num} вже є в цьому блоці 2x2." if in_block?(board, row, col, num)

  nil
end

# 13. Перевіряє перемогу: усі клітинки заповнені і правила не порушені
def win?(board)
  (0...SIZE).each do |r|
    (0...SIZE).each do |c|
      num = board[r][c]
      return false if num == 0
      return false if in_row?(board, r, c, num)
      return false if in_col?(board, r, c, num)
      return false if in_block?(board, r, c, num)
    end
  end
  true
end

# 14. Розбирає введений рядок "рядок стовпець число".
# Повертає [row, col, num] (індекси з нуля) або nil, якщо введення некоректне
def parse_input(input)
  parts = input.split
  return nil if parts.size != 3

  parts.each do |part|
    return nil unless part.match?(/\A\d\z/)
  end

  row = parts[0].to_i
  col = parts[1].to_i
  num = parts[2].to_i

  return nil if row < 1 || row > SIZE
  return nil if col < 1 || col > SIZE
  return nil if num < 0 || num > SIZE

  [row - 1, col - 1, num]
end

# 15. Виводить підказку з командами
def print_help
  puts "Команди:"
  puts "  рядок стовпець число  - зробити хід, наприклад: 1 2 3"
  puts "  рядок стовпець 0      - очистити клітинку"
  puts "  u                     - скасувати останній хід"
  puts "  h                     - показати цю довідку"
  puts "  q                     - завершити гру"
end

# 16. Виводить статистику
def print_stats(moves, errors)
  puts "Ходів: #{moves}, помилок: #{errors}"
end

# 17. Скасовує останній хід
def undo_move(board, history)
  if history.empty?
    puts "Немає ходів для скасування."
    return
  end

  row, col, old_value = history.pop
  board[row][col] = old_value
  puts "Останній хід скасовано."
end

# 18. Головний цикл гри
def play
  start_board = generate_board # нове випадкове поле
  board = copy_board(start_board)
  history = [] # тут зберігаємо [рядок, стовпець, старе значення]
  moves = 0
  errors = 0

  puts "=== СУДОКУ 4x4 ==="
  puts "Заповніть поле числами від 1 до 4 так, щоб вони не повторювались"
  puts "у рядку, стовпці та блоці 2x2."
  print_help

  loop do
    print_board(board)
    print "Ваш хід: "
    input = gets
    if input.nil? # кінець введення (Ctrl+Z / Ctrl+D)
      puts
      puts "Гру завершено."
      break
    end
    input = input.strip.downcase

    case input
    when "q"
      puts "Гру завершено достроково."
      print_stats(moves, errors)
      break
    when "h"
      print_help
      next
    when "u"
      undo_move(board, history)
      next
    end

    move = parse_input(input)
    if move.nil?
      puts "Помилка: некоректне введення. Введіть три числа: рядок (1-4), стовпець (1-4), число (0-4)."
      errors += 1
      next
    end

    row, col, num = move
    error = check_move(start_board, board, row, col, num)
    if error
      puts "Помилка: #{error}"
      errors += 1
      next
    end

    history << [row, col, board[row][col]]
    board[row][col] = num
    moves += 1

    if win?(board)
      print_board(board)
      puts "Вітаємо! Ви правильно заповнили поле!"
      print_stats(moves, errors)
      break
    end
  end
end

play
```

**Приклад гри:**
```text
    1 2   3 4
  +-----+-----+
1 | 1 . | . . |
2 | 4 . | 1 3 |
  +-----+-----+
3 | 3 . | 4 . |
4 | 2 . | . 1 |
  +-----+-----+

Ваш хід: 1 1 2
Помилка: Цю клітинку змінювати не можна - це початкове число.
Ваш хід: 1 2 1
Помилка: Число 1 вже є в рядку 1.
Ваш хід: 1 3 3
Помилка: Число 3 вже є в цьому блоці 2x2.
Ваш хід: abc
Помилка: некоректне введення. Введіть три числа: рядок (1-4), стовпець (1-4), число (0-4).
...
Вітаємо! Ви правильно заповнили поле!
Ходів: 8, помилок: 4
```

### Запуск

```bash
cd homework/lab03
ruby main.rb
```

---

## Лабораторна робота №4: Гра «Морський бій»

### Завдання
Розробити консольну гру «Морський бій», у якій користувач змагається з комп'ютером.

- Поле 10×10 показує кораблі, влучання, промахи та невідомі клітинки.
- Кораблі розставляються автоматично: 1 корабель на 4 клітинки, 2 — на 3, 3 — на 2 і 4 — на 1. Кораблі не перетинаються і не торкаються один одного, зокрема по діагоналі.
- Гравець вводить координати пострілу (наприклад, `B7`), комп'ютер стріляє у відповідь. Після влучання той самий учасник стріляє ще раз.
- Після пострілу виводиться результат: промах, влучання або знищення корабля. Повторний постріл у ту саму клітинку обробляється як помилка, і гравець вводить координати ще раз.
- Гра завершується, коли в одного з учасників знищено всі кораблі.
- Комп'ютер не стріляє двічі в ту саму клітинку.
- Меню: нова гра, правила, статистика, вихід.
- Ведеться статистика перемог і поразок. Вона зберігається у файлі `stats.json` і не зникає після закриття програми.

Позначення на полі: `#` — корабель, `X` — влучання, `*` — промах, `.` — невідома клітинка.

### Структура програми

| Файл | Призначення |
|---|---|
| `main.rb` | точка входу: запускає меню, обробляє `Ctrl+C` |
| `lib/menu.rb` | клас `Menu`: головне меню, правила, запуск гри |
| `lib/game.rb` | клас `Game`: одна партія, ходи гравця і комп'ютера |
| `lib/board.rb` | клас `Board`: поле 10×10, розстановка кораблів, постріли |
| `lib/ship.rb` | клас `Ship`: клітинки корабля, влучання, перевірка знищення |
| `lib/computer_player.rb` | клас `ComputerPlayer`: вибір пострілу без повторів |
| `lib/coordinates.rb` | модуль `Coordinates`: перетворення `"B7"` у рядок і стовпець |
| `lib/statistics.rb` | клас `Statistics`: перемоги та поразки, збереження у `stats.json` |
| `lib/errors.rb` | власні класи помилок |

Як виконано технічні вимоги:
- **класи та об'єкти:** `Board`, `Ship`, `Game`, `ComputerPlayer`, `Menu`, `Statistics`;
- **модулі:** увесь код розміщено в модулі `SeaBattle`, перетворення координат винесено в окремий модуль `Coordinates`;
- **`require` та `require_relative`:** `require 'json'` підключає стандартну бібліотеку для збереження статистики, `require_relative` з'єднує файли програми;
- **власні класи помилок:** `GameError` і класи-нащадки `InvalidCoordinateError` та `AlreadyShotError`;
- **`raise` та `rescue`:** `Coordinates.parse` і `Board#shoot` викидають помилки, `Game#player_turn` перехоплює їх через `rescue` і просить ввести координати ще раз; `Statistics` перехоплює помилки файлу (`Errno::ENOENT`, `JSON::ParserError`), тому відсутній або пошкоджений `stats.json` не ламає програму;
- **стійкість до некоректного введення:** неправильні координати, порожній рядок, повторний постріл, невідомий пункт меню та `Ctrl+C` не завершують програму аварійно.

### Реалізація

#### Точка входу (`homework/lab04/main.rb`)

```ruby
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
```

#### Власні помилки (`homework/lab04/lib/errors.rb`)

```ruby
# Власні класи помилок гри
module SeaBattle
  # Базова помилка гри, від неї наслідуються всі інші
  class GameError < StandardError; end

  # Некоректні координати (наприклад, "Z5" або "A11")
  class InvalidCoordinateError < GameError; end

  # Постріл у клітинку, куди вже стріляли
  class AlreadyShotError < GameError; end
end
```

#### Координати (`homework/lab04/lib/coordinates.rb`)

```ruby
require_relative 'errors'

module SeaBattle
  # Перетворення координат з тексту ("B7") у числа (рядок, стовпець) і навпаки
  module Coordinates
    LETTERS = %w[A B C D E F G H I J]

    # "B7" -> [6, 1]. Якщо введення неправильне - викидає InvalidCoordinateError
    def self.parse(text)
      text = text.to_s.strip.upcase
      raise InvalidCoordinateError, "Ви нічого не ввели." if text.empty?

      letter = text[0]
      number = text[1..]

      col = LETTERS.index(letter)
      raise InvalidCoordinateError, "Стовпець має бути літерою від A до J." if col.nil?

      unless number.match?(/\A\d+\z/)
        raise InvalidCoordinateError, "Після літери має бути число від 1 до 10."
      end

      row = number.to_i - 1
      raise InvalidCoordinateError, "Рядок має бути від 1 до 10." if row < 0 || row > 9

      [row, col]
    end

    # [6, 1] -> "B7"
    def self.to_text(row, col)
      "#{LETTERS[col]}#{row + 1}"
    end
  end
end
```

#### Корабель (`homework/lab04/lib/ship.rb`)

```ruby
module SeaBattle
  # Корабель: список його клітинок і кількість влучань
  class Ship
    def initialize(cells)
      @cells = cells # масив координат [[рядок, стовпець], ...]
      @size = cells.size
      @hits = 0
    end

    # Чи належить клітинка цьому кораблю
    def include?(row, col)
      @cells.include?([row, col])
    end

    def hit!
      @hits += 1
    end

    def sunk?
      @hits >= @size
    end
  end
end
```

#### Ігрове поле (`homework/lab04/lib/board.rb`)

```ruby
require_relative 'ship'
require_relative 'errors'
require_relative 'coordinates'

module SeaBattle
  # Ігрове поле 10x10
  # Стан клітинки: :empty - порожньо, :ship - корабель,
  #                :hit - влучання, :miss - промах
  class Board
    SIZE = 10
    # 1 корабель на 4 клітинки, 2 на 3, 3 на 2, 4 на 1
    FLEET = [4, 3, 3, 2, 2, 2, 1, 1, 1, 1]

    def initialize
      @grid = Array.new(SIZE) { Array.new(SIZE, :empty) }
      @ships = []
    end

    # Автоматично розставляє всі кораблі флоту
    def place_ships_randomly
      FLEET.each do |size|
        loop do
          row = rand(SIZE)
          col = rand(SIZE)
          horizontal = [true, false].sample
          cells = ship_cells(row, col, size, horizontal)

          if can_place?(cells)
            add_ship(cells)
            break
          end
        end
      end
    end

    # Постріл у клітинку. Повертає :miss, :hit або :sunk
    def shoot(row, col)
      cell = @grid[row][col]

      if cell == :hit || cell == :miss
        raise AlreadyShotError, "У клітинку #{Coordinates.to_text(row, col)} ви вже стріляли."
      end

      if cell == :empty
        @grid[row][col] = :miss
        return :miss
      end

      @grid[row][col] = :hit
      ship = find_ship(row, col)
      ship.hit!
      ship.sunk? ? :sunk : :hit
    end

    # Чи знищені всі кораблі на полі
    def all_sunk?
      @ships.all? { |ship| ship.sunk? }
    end

    # Повертає поле як масив рядків тексту.
    # show_ships = false - кораблі приховані (поле суперника)
    def lines(show_ships)
      result = ["   " + Coordinates::LETTERS.join(" ")]
      @grid.each_with_index do |row, r|
        cells = row.map { |cell| symbol(cell, show_ships) }
        result << "#{(r + 1).to_s.rjust(2)} #{cells.join(' ')}"
      end
      result
    end

    private

    # Клітинки корабля, що починається з (row, col)
    def ship_cells(row, col, size, horizontal)
      (0...size).map do |i|
        horizontal ? [row, col + i] : [row + i, col]
      end
    end

    # Корабель влазить у поле і не торкається інших кораблів (навіть по діагоналі)
    def can_place?(cells)
      cells.all? do |row, col|
        inside?(row, col) && free_around?(row, col)
      end
    end

    # Перевіряє клітинку та всі 8 сусідніх клітинок
    def free_around?(row, col)
      (row - 1..row + 1).each do |r|
        (col - 1..col + 1).each do |c|
          next unless inside?(r, c)
          return false if @grid[r][c] == :ship
        end
      end
      true
    end

    def inside?(row, col)
      row >= 0 && row < SIZE && col >= 0 && col < SIZE
    end

    def add_ship(cells)
      cells.each { |row, col| @grid[row][col] = :ship }
      @ships << Ship.new(cells)
    end

    def find_ship(row, col)
      @ships.find { |ship| ship.include?(row, col) }
    end

    # Символ для відображення клітинки
    def symbol(cell, show_ships)
      case cell
      when :hit then "X"
      when :miss then "*"
      when :ship then show_ships ? "#" : "."
      else "."
      end
    end
  end
end
```

#### Комп'ютерний суперник (`homework/lab04/lib/computer_player.rb`)

```ruby
require_relative 'board'

module SeaBattle
  # Комп'ютерний суперник: стріляє у випадкові клітинки без повторів
  class ComputerPlayer
    def initialize
      @shots = [] # клітинки, куди комп'ютер вже стріляв
    end

    def next_shot
      loop do
        row = rand(Board::SIZE)
        col = rand(Board::SIZE)

        unless @shots.include?([row, col])
          @shots << [row, col]
          return [row, col]
        end
      end
    end
  end
end
```

#### Партія гри (`homework/lab04/lib/game.rb`)

```ruby
require_relative 'board'
require_relative 'computer_player'
require_relative 'coordinates'
require_relative 'errors'

module SeaBattle
  # Одна партія гри: гравець проти комп'ютера
  class Game
    def initialize
      @player_board = Board.new
      @computer_board = Board.new
      @player_board.place_ships_randomly
      @computer_board.place_ships_randomly
      @computer = ComputerPlayer.new
    end

    # Запускає партію. Повертає :win, :lose або :quit
    def play
      loop do
        show_boards

        result = player_turn
        return :quit if result == :quit

        if @computer_board.all_sunk?
          show_boards
          puts "Ви знищили всі кораблі комп'ютера. ПЕРЕМОГА!"
          return :win
        end

        # після влучання гравець стріляє ще раз
        next if result == :hit || result == :sunk

        computer_turn

        if @player_board.all_sunk?
          show_boards
          puts "Комп'ютер знищив усі ваші кораблі. ПОРАЗКА!"
          return :lose
        end
      end
    end

    private

    # Хід гравця: питає координати, поки не буде правильного пострілу
    def player_turn
      loop do
        print "Ваш постріл (наприклад, B7) або q - вийти в меню: "
        input = gets
        return :quit if input.nil?

        input = input.strip
        return :quit if input.downcase == "q"

        begin
          row, col = Coordinates.parse(input)
          result = @computer_board.shoot(row, col)
          puts "Ваш постріл у #{Coordinates.to_text(row, col)}: #{result_text(result)}"
          return result
        rescue GameError => e
          puts "Помилка: #{e.message}"
        end
      end
    end

    # Хід комп'ютера: стріляє, поки влучає
    def computer_turn
      loop do
        row, col = @computer.next_shot
        result = @player_board.shoot(row, col)
        puts "Комп'ютер стріляє в #{Coordinates.to_text(row, col)}: #{result_text(result)}"

        return if result == :miss || @player_board.all_sunk?
      end
    end

    def result_text(result)
      case result
      when :miss then "промах"
      when :hit then "влучання!"
      when :sunk then "корабель знищено!"
      end
    end

    # Виводить два поля поруч
    def show_boards
      left = @player_board.lines(true)
      right = @computer_board.lines(false)

      puts
      puts "Ваше поле".ljust(26) + "Поле комп'ютера"
      left.each_with_index do |line, i|
        puts line.ljust(26) + right[i]
      end
      puts
    end
  end
end
```

#### Статистика (`homework/lab04/lib/statistics.rb`)

```ruby
require 'json'

module SeaBattle
  # Статистика перемог і поразок.
  # Зберігається у файлі stats.json, тому не зникає після закриття програми.
  class Statistics
    FILE_PATH = File.join(__dir__, '..', 'stats.json')

    def initialize
      @wins = 0
      @losses = 0
      load_from_file
    end

    def add_win
      @wins += 1
      save_to_file
    end

    def add_loss
      @losses += 1
      save_to_file
    end

    def show
      puts
      puts "--- Статистика ---"
      puts "Перемог: #{@wins}"
      puts "Поразок: #{@losses}"
      puts "Усього ігор: #{@wins + @losses}"
    end

    private

    # Читає статистику з файлу. Якщо файлу немає або він пошкоджений - починаємо з нуля
    def load_from_file
      data = JSON.parse(File.read(FILE_PATH))

      unless data.is_a?(Hash) && valid_count?(data['wins']) && valid_count?(data['losses'])
        puts "У файлі статистики некоректні дані, статистику почато з нуля."
        return
      end

      @wins = data['wins']
      @losses = data['losses']
    rescue Errno::ENOENT
      # файлу ще немає - це перша гра, нічого не робимо
    rescue JSON::ParserError, SystemCallError
      puts "Не вдалося прочитати файл статистики, статистику почато з нуля."
    end

    def save_to_file
      data = { 'wins' => @wins, 'losses' => @losses }
      File.write(FILE_PATH, JSON.pretty_generate(data))
    rescue SystemCallError, IOError => e
      puts "Не вдалося зберегти статистику: #{e.message}"
    end

    # Кількість ігор - ціле невід'ємне число
    def valid_count?(value)
      value.is_a?(Integer) && value >= 0
    end
  end
end
```

#### Меню (`homework/lab04/lib/menu.rb`)

```ruby
require_relative 'game'
require_relative 'statistics'

module SeaBattle
  # Головне меню програми
  class Menu
    def initialize
      @stats = Statistics.new
    end

    def run
      puts "=== МОРСЬКИЙ БІЙ ==="

      loop do
        puts
        puts "1 - Нова гра"
        puts "2 - Правила"
        puts "3 - Статистика"
        puts "0 - Вихід"
        print "Ваш вибір: "

        input = gets
        break if input.nil?

        case input.strip
        when "1" then start_game
        when "2" then show_rules
        when "3" then @stats.show
        when "0" then break
        else puts "Немає такого пункту меню. Введіть 0, 1, 2 або 3."
        end
      end

      puts "До побачення!"
    end

    private

    def start_game
      result = Game.new.play

      case result
      when :win then @stats.add_win
      when :lose then @stats.add_loss
      when :quit then puts "Гру перервано, вона не враховується в статистиці."
      end
    end

    def show_rules
      puts
      puts "--- Правила ---"
      puts "У кожного гравця поле 10x10 і 10 кораблів:"
      puts "  1 корабель на 4 клітинки, 2 - на 3, 3 - на 2, 4 - на 1."
      puts "Кораблі розставляються автоматично і не торкаються один одного."
      puts "Постріл вводиться як літера стовпця (A-J) і номер рядка (1-10), наприклад: B7."
      puts "Якщо влучили - стріляєте ще раз. Якщо промахнулися - хід переходить суперникові."
      puts "Перемагає той, хто першим знищить усі кораблі суперника."
      puts "Позначення: # - корабель, X - влучання, * - промах, . - невідома клітинка."
      puts "Статистика перемог і поразок зберігається у файлі stats.json."
    end
  end
end
```

**Приклад гри:**
```text
Ваше поле                 Поле комп'ютера
   A B C D E F G H I J       A B C D E F G H I J
 1 . . . . . . . # . .     1 * . . . . . . . . .
 2 * . . . . . . # . #     2 . . . . . . . . . .
 3 . . . # . . . # . .     3 . . . . . . . . . .
 4 # . . # . . . . . #     4 . . . . . . . . . .
 5 # . . # . . . . . #     5 . . . . . . . . . .
 6 . . . # . . . . . .     6 . . . . . . . . . .
 7 . . . . . . . . . #     7 . . . . . . . . . .
 8 . . . . . . . . . #     8 . . . . . . . . . .
 9 . . # # # . . . . .     9 . . . . . . . . . .
10 # . . . . . # . # .    10 . . . . . . . . . .

Ваш постріл (наприклад, B7) або q - вийти в меню: Z5
Помилка: Стовпець має бути літерою від A до J.
Ваш постріл (наприклад, B7) або q - вийти в меню: A11
Помилка: Рядок має бути від 1 до 10.
Ваш постріл (наприклад, B7) або q - вийти в меню: A1
Помилка: У клітинку A1 ви вже стріляли.
```

### Запуск

```bash
cd homework/lab04
ruby main.rb
```

---

## Лабораторна робота №5: ExpenseTracker — облік витрат

### Завдання
Розробити консольну програму ExpenseTracker, яка веде облік витрат, імпортує записи з JSON-файлів і показує статистику. Програма має коректно реагувати на помилки користувача й некоректні дані та не втрачати вже наявні записи.

Меню програми:
- додавання витрати;
- перегляд усіх витрат;
- фільтрація за категорією та періодом;
- видалення витрати за ідентифікатором із підтвердженням;
- статистика;
- імпорт витрат із JSON-файла;
- завершення роботи.

Поля запису:

| Поле | Вимоги |
|---|---|
| `id` | унікальний додатний цілий ідентифікатор |
| `date` | реальна календарна дата у форматі `YYYY-MM-DD` |
| `amount_in_kopecks` | додатне ціле число копійок |
| `category` | одна з категорій: `food`, `transport`, `study`, `entertainment`, `other` |
| `description` | непорожній текст до 200 символів після видалення крайніх пробілів |

Суму вводять цілим числом копійок, а в таблицях вона показується в гривнях: `12550` → `125.50`.

### Структура програми

| Файл | Призначення |
|---|---|
| `main.rb` | точка входу: завантажує дані, запускає меню; лише тут `warn` і `exit` з кодом помилки |
| `lib/errors.rb` | власні класи помилок: `Error` і нащадки `FileError`, `MissingFileError`, `DataError`, `ValidationError` |
| `lib/expense.rb` | клас `Expense`: одна витрата і перевірка кожного поля |
| `lib/json_file.rb` | модуль `JsonFile`: читання масиву з JSON-файла і безпечний запис |
| `lib/tracker.rb` | клас `Tracker`: список витрат, додавання, видалення, імпорт, фільтри, статистика |
| `lib/menu.rb` | клас `Menu`: діалог з користувачем, таблиці, перевірка введення |
| `data/import_example.json` | приклад коректного файла для імпорту |
| `data/import_with_errors.json` | приклад файла з помилками (імпорт має відмовити) |
| `data/expenses.json` | файл з витратами, створюється під час роботи (у `.gitignore`) |

### Як виконано вимоги

**Перевірка даних.** Усі правила для полів записані в одному місці — у методах `Expense.check_id`, `check_date`, `check_amount`, `check_category`, `check_description`. Їх використовують і завантаження файла, і імпорт, і меню під час ручного введення.
- Дата перевіряється у два кроки: регулярний вираз `\A\d{4}-\d{2}-\d{2}\z` перевіряє формат, `Date.valid_date?` — що така дата існує (`2026-02-30` не пройде).
- Сума з JSON має бути саме `Integer`: `"5000"` (рядок) і `125.5` (дробове) відхиляються. Під час введення використовується `Integer(text, 10)`, а не `to_i`, бо `"12abc".to_i` дає `12`, а `Integer` викидає `ArgumentError`.
- Опис зберігається вже без крайніх пробілів.

**Ідентифікатори.** Новий `id` = найбільший наявний + 1 (а не «кількість + 1», бо після видалення кількість зменшується). Під час імпорту `id` з файла не використовуються: програма видає нові, тому конфліктів з наявними записами немає.

**Файл даних при запуску:**
- файла немає — робота починається з порожнього списку;
- у файлі `[]` — коректний порожній список;
- файл порожній, пошкоджений JSON, не масив, некоректний запис або повторюваний `id` — `DataError`: повідомлення «Помилка даних», код виходу `2`, файл не перезаписується;
- файл не вдалося прочитати (немає прав, на місці файла папка) — `FileError`: повідомлення «Помилка читання», код виходу `3`.

**Збереження змін.** Файл записується після кожного успішного додавання, видалення та імпорту.
- Спочатку дані пишуться в тимчасовий файл `expenses.json.tmp`, потім він перейменовується (`File.rename`). Якщо запис зламається посередині, старий файл залишиться цілим.
- `Tracker#save_changes` спершу записує файл і лише після успіху замінює список у пам'яті. Якщо записати не вдалося, список у пам'яті залишається попереднім, а користувач бачить повідомлення «Витрату НЕ додано» замість повідомлення про успіх.

**Імпорт** працює за правилом «все або нічого»: якщо хоч один запис некоректний, не додається жоден, а програма показує список усіх проблем з номерами записів. Відсутній файл, порожній файл, пошкоджений JSON і порожній масив теж дають зрозуміле повідомлення, наявні записи не змінюються.

**Перегляд і статистика.**
- Таблиці відсортовані за датою, для однакових дат — за `id` (`sort_by { |e| [e.date, e.id] }`).
- Статистика: загальна сума, сума за кожною категорією (зокрема нульові), найбільша витрата (якщо таких кілька — показуються всі), сума за період включно з обома датами.
- Початкова дата періоду не може бути пізнішою за кінцеву — тоді програма просить ввести період ще раз.
- Для порожнього результату фільтра чи періоду виводиться повідомлення і сума `0.00 грн`.

**Власні помилки.** Усі помилки програми наслідуються від `ExpenseTracker::Error < StandardError` і розрізняються за класом, а не за текстом повідомлення:
- `FileError` — файл не вдалося прочитати або записати (`MissingFileError` — файла немає);
- `DataError` — файл прочитано, але вміст некоректний;
- `ValidationError` — некоректне значення одного поля.

Код у `lib/` лише повертає дані або викидає винятки: низькорівневі `Errno::*` і `JSON::ParserError` перетворюються на власні класи. Повідомлення про помилку запуску і `exit` робить тільки `main.rb`, а помилки пишуться через `warn` у stderr. Під час роботи меню перехоплює `FileError` і `DataError`, показує зрозуміле повідомлення і повертається в меню.

**Шляхи.** Файл даних шукається відносно самої програми (`File.expand_path('data/expenses.json', __dir__)`), тому її можна запускати з будь-якої папки. Шлях для імпорту вводиться відносно папки, з якої запущено програму, а в повідомленнях показується повний шлях.

**Помилки введення.** Неправильний пункт меню — повідомлення, і меню показується знову. Некоректне значення поля — повідомлення, і програма питає це поле ще раз. Порожній рядок скасовує поточну дію й повертає в меню. `Ctrl+C` і кінець введення не завершують програму аварійно.

### Реалізація

#### Точка входу (`homework/lab05/main.rb`)

```ruby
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
```

#### Власні помилки (`homework/lab05/lib/errors.rb`)

```ruby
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
```

#### Витрата (`homework/lab05/lib/expense.rb`)

```ruby
require 'date'
require_relative 'errors'

module ExpenseTracker
  # Одна витрата.
  # Поля можна лише читати (attr_reader): змінити запис після створення не можна,
  # тому некоректний стан у ньому з'явитися не може - усе перевіряється в initialize.
  class Expense
    CATEGORIES = %w[food transport study entertainment other].freeze
    MAX_DESCRIPTION_LENGTH = 200
    FIELDS = %w[id date amount_in_kopecks category description].freeze

    # Формат YYYY-MM-DD. \A і \z - початок і кінець всього значення
    DATE_FORMAT = /\A(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})\z/

    attr_reader :id, :date, :amount_in_kopecks, :category, :description

    def initialize(id:, date:, amount_in_kopecks:, category:, description:)
      @id = Expense.check_id(id)
      @date = Expense.check_date(date)
      @amount_in_kopecks = Expense.check_amount(amount_in_kopecks)
      @category = Expense.check_category(category)
      @description = Expense.check_description(description)
    end

    # Створює витрату з хеша, прочитаного з JSON (ключі в JSON - рядки, не символи).
    # new_id використовується під час імпорту: тоді id з файла не потрібен,
    # бо програма видає власний.
    def self.from_hash(record, new_id = nil)
      raise ValidationError, "запис має бути об'єктом JSON {...}" unless record.is_a?(Hash)

      FIELDS.each do |field|
        next if field == 'id' && new_id

        raise ValidationError, "немає поля '#{field}'" unless record.key?(field)
      end

      Expense.new(
        id: new_id || record['id'],
        date: record['date'],
        amount_in_kopecks: record['amount_in_kopecks'],
        category: record['category'],
        description: record['description']
      )
    end

    # Хеш для збереження в JSON
    def to_h
      {
        'id' => @id,
        'date' => @date,
        'amount_in_kopecks' => @amount_in_kopecks,
        'category' => @category,
        'description' => @description
      }
    end

    # --- Перевірки окремих полів ---
    # Кожна повертає коректне значення або викидає ValidationError.
    # Їх використовує і initialize, і меню (щоб перевіряти введення користувача).
    # value.inspect показує значення так, як воно записане в коді: "5" і 5 видно по-різному.

    def self.check_id(value)
      unless value.is_a?(Integer) && value.positive?
        raise ValidationError, "id має бути додатним цілим числом (отримано: #{value.inspect})"
      end

      value
    end

    def self.check_date(value)
      match = value.is_a?(String) && DATE_FORMAT.match(value)

      unless match
        raise ValidationError, "дата має бути у форматі YYYY-MM-DD (отримано: #{value.inspect})"
      end

      # Формат правильний, але чи існує така дата? 2026-02-30 - ні.
      unless Date.valid_date?(match[:year].to_i, match[:month].to_i, match[:day].to_i)
        raise ValidationError, "дати #{value} не існує в календарі"
      end

      value
    end

    def self.check_amount(value)
      # Float (125.5) і рядок ("12550") не приймаємо - лише ціле число копійок
      unless value.is_a?(Integer) && value.positive?
        raise ValidationError,
              "сума має бути додатним цілим числом копійок (отримано: #{value.inspect})"
      end

      value
    end

    def self.check_category(value)
      unless CATEGORIES.include?(value)
        raise ValidationError,
              "категорія має бути однією з: #{CATEGORIES.join(', ')} (отримано: #{value.inspect})"
      end

      value
    end

    def self.check_description(value)
      raise ValidationError, 'опис має бути текстом' unless value.is_a?(String)
      raise ValidationError, 'опис містить некоректні символи' unless value.valid_encoding?

      text = value.strip
      raise ValidationError, 'опис не може бути порожнім' if text.empty?

      if text.length > MAX_DESCRIPTION_LENGTH
        raise ValidationError,
              "опис задовгий: #{text.length} символів, максимум #{MAX_DESCRIPTION_LENGTH}"
      end

      text
    end
  end
end
```

#### Робота з JSON-файлами (`homework/lab05/lib/json_file.rb`)

```ruby
require 'json'
require 'fileutils'
require_relative 'errors'

module ExpenseTracker
  # Читання та запис JSON-файлів з масивом записів.
  # Тут лише робота з файлом і форматом JSON; чи правильні самі записи - перевіряє Expense.
  module JsonFile
    # Повертає масив з файла.
    # Не вдалося прочитати - FileError (MissingFileError, якщо файла немає),
    # прочитали, але вміст не масив JSON - DataError
    def self.read_array(path)
      begin
        # "bom|utf-8" - якщо файл збережено в Блокноті з BOM, Ruby його прибере
        text = File.read(path, encoding: 'bom|utf-8')
      rescue Errno::ENOENT
        raise MissingFileError, "файл '#{path}' не знайдено"
      rescue SystemCallError, IOError => e
        raise FileError, "не вдалося прочитати файл '#{path}': #{e.message}"
      end

      raise DataError, "файл '#{path}' не в кодуванні UTF-8" unless text.valid_encoding?
      raise DataError, "файл '#{path}' порожній (це не JSON)" if text.strip.empty?

      begin
        data = JSON.parse(text)
      rescue JSON::ParserError => e
        raise DataError, "файл '#{path}' містить пошкоджений JSON: #{e.message}"
      end

      # Синтаксично правильний JSON - ще не правильні дані: {} або 5 нам не підходять
      unless data.is_a?(Array)
        raise DataError, "у файлі '#{path}' має бути масив записів [...]"
      end

      data
    end

    # Записує масив у файл.
    # File.write спершу очищає файл, тому пишемо в тимчасовий файл, а потім
    # перейменовуємо його. Якщо запис зламається посередині - старий файл залишиться цілим.
    def self.write_array(path, data)
      FileUtils.mkdir_p(File.dirname(path))
      temp_path = "#{path}.tmp"
      File.write(temp_path, JSON.pretty_generate(data))
      File.rename(temp_path, path)
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося зберегти файл '#{path}': #{e.message}"
    end
  end
end
```

#### Список витрат (`homework/lab05/lib/tracker.rb`)

```ruby
require_relative 'expense'
require_relative 'json_file'
require_relative 'errors'

module ExpenseTracker
  # Список витрат: додавання, видалення, імпорт, фільтри, статистика.
  # Кожна зміна одразу зберігається у файл. Якщо зберегти не вдалося -
  # список у пам'яті повертається до попереднього стану.
  class Tracker
    attr_reader :file_path

    def initialize(file_path)
      @file_path = file_path
      @new_file = false
      @expenses = load_expenses
    end

    # Чи файла даних ще не було (перший запуск)
    def new_file?
      @new_file
    end

    def count
      @expenses.size
    end

    def empty?
      @expenses.empty?
    end

    # Усі витрати за датою, а для однакових дат - за id
    def all
      sorted(@expenses)
    end

    def find(id)
      @expenses.find { |expense| expense.id == id }
    end

    # Додає витрату з новим id і зберігає файл. Повертає створену витрату
    def add(date:, amount_in_kopecks:, category:, description:)
      expense = Expense.new(
        id: next_id,
        date: date,
        amount_in_kopecks: amount_in_kopecks,
        category: category,
        description: description
      )

      save_changes(@expenses + [expense])
      expense
    end

    # Видаляє витрату за id і зберігає файл. Повертає видалену витрату або nil
    def delete(id)
      expense = find(id)
      return nil if expense.nil?

      save_changes(@expenses.select { |item| item.id != id })
      expense
    end

    # Імпортує записи з JSON-файла. Повертає масив доданих витрат.
    # Правило "все або нічого": якщо хоч один запис некоректний, не додаємо жодного.
    # id з файла імпорту не використовуються - програма видає нові, починаючи з next_id,
    # тому вони не конфліктують з наявними.
    def import(path)
      records = JsonFile.read_array(path)
      raise DataError, 'у файлі немає жодного запису' if records.empty?

      imported = []
      errors = []
      id = next_id

      records.each_with_index do |record, index|
        begin
          imported << Expense.from_hash(record, id)
          id += 1
        rescue ValidationError => e
          errors << "запис №#{index + 1}: #{e.message}"
        end
      end

      raise DataError, errors.join("\n") unless errors.empty?

      save_changes(@expenses + imported)
      imported
    end

    # Фільтр: category - одна категорія, from/to - період включно з обома датами.
    # nil означає "без обмеження".
    def filter(category: nil, from: nil, to: nil)
      result = @expenses
      result = result.select { |expense| expense.category == category } if category
      # Дати у форматі YYYY-MM-DD можна порівнювати як рядки:
      # "2026-01-15" < "2026-02-01", бо рік, місяць і день мають фіксовану довжину
      result = result.select { |expense| expense.date >= from } if from
      result = result.select { |expense| expense.date <= to } if to
      sorted(result)
    end

    # Сума в копійках (усіх витрат або переданого списку)
    def total(expenses = @expenses)
      expenses.map { |expense| expense.amount_in_kopecks }.sum
    end

    # { "food" => 12550, "transport" => 0, ... } - для кожної категорії, навіть порожньої
    def totals_by_category
      result = {}
      Expense::CATEGORIES.each do |category|
        result[category] = total(filter(category: category))
      end
      result
    end

    # Найбільші витрати: якщо максимальна сума в кількох записах - повертаємо всі
    def largest
      return [] if empty?

      max_amount = @expenses.map { |expense| expense.amount_in_kopecks }.max
      sorted(@expenses.select { |expense| expense.amount_in_kopecks == max_amount })
    end

    private

    def sorted(expenses)
      # Масиви порівнюються поелементно: спершу дата, при рівності - id
      expenses.sort_by { |expense| [expense.date, expense.id] }
    end

    # Новий id = найбільший наявний + 1. Не "кількість + 1", бо після
    # видалення кількість зменшується і id міг би повторитися
    def next_id
      return 1 if empty?

      @expenses.map { |expense| expense.id }.max + 1
    end

    # Спершу зберігаємо новий список у файл, і лише після успіху замінюємо список у пам'яті.
    # Якщо файл не записався - JsonFile викине FileError, а @expenses залишиться старим.
    # (Старий масив ми не змінюємо: @expenses + [...] і select створюють нові масиви.)
    def save_changes(new_expenses)
      JsonFile.write_array(@file_path, new_expenses.map { |expense| expense.to_h })
      @expenses = new_expenses
    end

    def load_expenses
      begin
        records = JsonFile.read_array(@file_path)
      rescue MissingFileError
        @new_file = true
        return []
      end

      expenses = []
      records.each_with_index do |record, index|
        begin
          expenses << Expense.from_hash(record)
        rescue ValidationError => e
          raise DataError, "у файлі '#{@file_path}' некоректний запис №#{index + 1}: #{e.message}"
        end
      end

      check_unique_ids(expenses)
      expenses
    end

    def check_unique_ids(expenses)
      ids = expenses.map { |expense| expense.id }
      duplicate = ids.find { |id| ids.count(id) > 1 }
      return if duplicate.nil?

      raise DataError, "у файлі '#{@file_path}' id #{duplicate} повторюється"
    end
  end
end
```

#### Меню (`homework/lab05/lib/menu.rb`)

```ruby
require_relative 'tracker'
require_relative 'errors'

module ExpenseTracker
  # Консольне меню: читає введення користувача і показує результати.
  # Уся логіка роботи з витратами - у Tracker, тут лише діалог з користувачем.
  class Menu
    CATEGORY_NAMES = {
      'food' => 'їжа',
      'transport' => 'транспорт',
      'study' => 'навчання',
      'entertainment' => 'розваги',
      'other' => 'інше'
    }.freeze

    YES_ANSWERS = %w[y yes т так].freeze
    NO_ANSWERS = %w[n no н ні].freeze

    def initialize(tracker)
      @tracker = tracker
    end

    def run
      puts '=== ExpenseTracker: облік витрат ==='
      show_load_info

      loop do
        puts
        puts '--- Головне меню ---'
        puts '1 - Додати витрату'
        puts '2 - Переглянути всі витрати'
        puts '3 - Фільтрувати витрати'
        puts '4 - Видалити витрату'
        puts '5 - Статистика'
        puts '6 - Імпорт з JSON-файла'
        puts '0 - Вихід'
        print 'Ваш вибір: '

        choice = read_line
        break if choice.nil? # кінець введення (Ctrl+Z / Ctrl+D)

        case choice
        when '1' then run_action { add_expense }
        when '2' then show_all
        when '3' then filter_menu
        when '4' then run_action { delete_expense }
        when '5' then statistics_menu
        when '6' then run_action { import_expenses }
        when '0' then break
        else puts 'Немає такого пункту меню. Введіть число від 0 до 6.'
        end
      end

      puts 'До побачення!'
    end

    private

    # Виконує дію з блоку. Якщо користувач ввів порожній рядок - дію скасовано,
    # повертаємось у меню, звідки дію було викликано
    def run_action
      yield
    rescue InputCancelled
      puts 'Дію скасовано.'
    end

    def show_load_info
      if @tracker.new_file?
        puts "Файл даних ще не створено, починаємо з порожнього списку (#{@tracker.file_path})."
      else
        puts "Завантажено записів: #{@tracker.count}."
      end
    end

    # --- 1. Додавання ---

    def add_expense
      puts
      puts '--- Нова витрата (порожній рядок - скасувати) ---'
      date = ask_date('Дата (YYYY-MM-DD): ')
      amount = ask_amount
      category = ask_category
      description = ask_description

      expense = @tracker.add(
        date: date,
        amount_in_kopecks: amount,
        category: category,
        description: description
      )
      puts "Витрату додано і збережено, id = #{expense.id}."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Витрату НЕ додано: список залишився таким, як був до цієї дії.'
    end

    # --- 2. Перегляд ---

    def show_all
      puts
      puts '--- Усі витрати ---'
      show_list(@tracker.all, 'Записів ще немає.')
    end

    # --- 3. Фільтрація ---

    def filter_menu
      loop do
        puts
        puts '--- Фільтрація ---'
        puts '1 - За категорією'
        puts '2 - За періодом'
        puts '3 - За категорією і періодом'
        puts '0 - Назад'
        print 'Ваш вибір: '

        choice = read_line
        return if choice.nil? || choice == '0'

        case choice
        when '1' then run_action { filter_by(category: ask_category) }
        when '2' then run_action { filter_by_period }
        when '3' then run_action { filter_by_category_and_period }
        else puts 'Немає такого пункту. Введіть 0, 1, 2 або 3.'
        end
      end
    end

    def filter_by_period
      from, to = ask_period
      filter_by(from: from, to: to)
    end

    def filter_by_category_and_period
      category = ask_category
      from, to = ask_period
      filter_by(category: category, from: from, to: to)
    end

    def filter_by(category: nil, from: nil, to: nil)
      puts
      title = 'Результат фільтра:'
      title += " категорія #{category};" if category
      title += " період #{from} - #{to};" if from
      puts title
      show_list(@tracker.filter(category: category, from: from, to: to),
                'Витрат за цими умовами не знайдено.')
    end

    # --- 4. Видалення ---

    def delete_expense
      puts
      if @tracker.empty?
        puts 'Записів немає, видаляти нічого.'
        return
      end

      puts '--- Видалення витрати (порожній рядок - скасувати) ---'
      id = ask_id
      expense = @tracker.find(id)

      if expense.nil?
        puts "Витрати з id #{id} немає."
        return
      end

      print_table([expense])
      unless confirm?('Видалити цю витрату? (y/n): ')
        puts 'Видалення скасовано.'
        return
      end

      @tracker.delete(id)
      puts "Витрату з id #{id} видалено, зміни збережено."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Витрату НЕ видалено: список залишився таким, як був до цієї дії.'
    end

    # --- 5. Статистика ---

    def statistics_menu
      loop do
        puts
        puts '--- Статистика ---'
        puts '1 - Загальна статистика'
        puts '2 - Сума за період'
        puts '0 - Назад'
        print 'Ваш вибір: '

        choice = read_line
        return if choice.nil? || choice == '0'

        case choice
        when '1' then show_statistics
        when '2' then run_action { show_period_total }
        else puts 'Немає такого пункту. Введіть 0, 1 або 2.'
        end
      end
    end

    def show_statistics
      puts
      puts "Кількість записів: #{@tracker.count}"
      puts "Загальна сума: #{money(@tracker.total)} грн"

      puts
      puts 'Сума за категоріями:'
      @tracker.totals_by_category.each do |category, amount|
        puts "  #{category_label(category).ljust(28)} #{money(amount).rjust(12)} грн"
      end

      puts
      largest = @tracker.largest
      if largest.empty?
        puts 'Найбільша витрата: записів немає, сума 0.00 грн.'
      else
        puts "Найбільша витрата (#{money(largest.first.amount_in_kopecks)} грн), записів: #{largest.size}"
        print_table(largest)
      end
    end

    def show_period_total
      from, to = ask_period
      expenses = @tracker.filter(from: from, to: to)

      puts
      if expenses.empty?
        puts "За період #{from} - #{to} витрат немає."
      else
        puts "За період #{from} - #{to} записів: #{expenses.size}."
      end
      puts "Сума за період: #{money(@tracker.total(expenses))} грн"
    end

    # --- 6. Імпорт ---

    def import_expenses
      puts
      puts '--- Імпорт з JSON (порожній рядок - скасувати) ---'
      puts "Шлях вказується відносно папки, з якої запущено програму (#{Dir.pwd}),"
      puts 'наприклад: data/import_example.json'
      # expand_path робить повний шлях, щоб у повідомленнях було видно, де саме шукали файл
      path = File.expand_path(ask('Шлях до файла: '))

      imported = @tracker.import(path)
      puts "Імпортовано і збережено записів: #{imported.size}."
      print_table(imported)
    rescue DataError => e
      puts 'Імпорт не виконано, жодного запису не додано. Проблеми:'
      e.message.split("\n").each { |line| puts "  - #{line}" }
    rescue FileError => e
      puts "Імпорт не виконано: #{e.message}"
      puts 'Наявні записи не змінено.'
    end

    # --- Виведення ---

    # Таблиця + кількість і сума. Для порожнього списку - повідомлення і нульова сума
    def show_list(expenses, empty_message)
      if expenses.empty?
        puts empty_message
        puts 'Сума: 0.00 грн'
        return
      end

      print_table(expenses)
      puts "Записів: #{expenses.size}, сума: #{money(@tracker.total(expenses))} грн"
    end

    def print_table(expenses)
      puts "#{'ID'.ljust(5)}#{'Дата'.ljust(12)}#{'Сума, грн'.rjust(12)}  #{'Категорія'.ljust(15)}Опис"
      puts '-' * 70
      expenses.each do |expense|
        puts "#{expense.id.to_s.ljust(5)}#{expense.date.ljust(12)}" \
             "#{money(expense.amount_in_kopecks).rjust(12)}  " \
             "#{expense.category.ljust(15)}#{expense.description}"
      end
    end

    # 12550 копійок -> "125.50"
    def money(kopecks)
      hryvnias = kopecks / 100
      rest = kopecks % 100
      "#{hryvnias}.#{rest.to_s.rjust(2, '0')}"
    end

    def category_label(category)
      "#{category} (#{CATEGORY_NAMES[category]})"
    end

    # --- Введення ---

    # Рядок без крайніх пробілів, або nil, якщо введення закінчилось
    def read_line
      input = gets
      return nil if input.nil?

      input.strip
    end

    # Питання, на яке потрібна відповідь. Порожній рядок або кінець введення - скасування
    def ask(prompt)
      print prompt
      input = read_line
      raise InputCancelled if input.nil? || input.empty?

      input
    end

    # Далі кожен ask_* питає, поки не отримає коректне значення

    def ask_date(prompt)
      loop do
        text = ask(prompt)
        begin
          return Expense.check_date(text)
        rescue ValidationError => e
          puts "Помилка: #{e.message}. Спробуйте ще раз."
        end
      end
    end

    # Період: початкова дата не може бути пізнішою за кінцеву
    def ask_period
      loop do
        from = ask_date('Початкова дата (YYYY-MM-DD): ')
        to = ask_date('Кінцева дата (YYYY-MM-DD): ')
        return [from, to] if from <= to

        puts "Помилка: початкова дата #{from} пізніша за кінцеву #{to}. Введіть період ще раз."
      end
    end

    def ask_amount
      loop do
        text = ask('Сума в копійках (наприклад, 12550 = 125.50 грн): ')
        begin
          # Integer(..., 10), а не to_i: "abc".to_i дає 0, "12abc".to_i дає 12,
          # а Integer викине ArgumentError
          return Expense.check_amount(Integer(text, 10))
        rescue ArgumentError
          puts 'Помилка: введіть ціле число копійок, без крапки, коми та літер.'
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def ask_category
      puts 'Категорії:'
      Expense::CATEGORIES.each_with_index do |category, index|
        puts "  #{index + 1} - #{category_label(category)}"
      end

      loop do
        text = ask('Категорія (номер або назва): ').downcase

        # можна ввести номер зі списку або назву англійською
        if text.match?(/\A\d+\z/) && text.to_i.between?(1, Expense::CATEGORIES.size)
          return Expense::CATEGORIES[text.to_i - 1]
        end
        return text if Expense::CATEGORIES.include?(text)

        puts "Помилка: немає такої категорії. Введіть номер від 1 до #{Expense::CATEGORIES.size} або назву."
      end
    end

    def ask_description
      loop do
        text = ask("Опис (до #{Expense::MAX_DESCRIPTION_LENGTH} символів): ")
        begin
          return Expense.check_description(text)
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def ask_id
      loop do
        text = ask('id витрати: ')
        begin
          return Expense.check_id(Integer(text, 10))
        rescue ArgumentError
          puts 'Помилка: id - це ціле число.'
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def confirm?(prompt)
      loop do
        answer = ask(prompt).downcase
        return true if YES_ANSWERS.include?(answer)
        return false if NO_ANSWERS.include?(answer)

        puts 'Введіть y (так) або n (ні).'
      end
    end
  end
end
```

### Приклад роботи

Додавання з помилками введення:

```text
--- Нова витрата (порожній рядок - скасувати) ---
Дата (YYYY-MM-DD): 2026-02-30
Помилка: дати 2026-02-30 не існує в календарі. Спробуйте ще раз.
Дата (YYYY-MM-DD): 2026-12-12
Сума в копійках (наприклад, 12550 = 125.50 грн): abc
Помилка: введіть ціле число копійок, без крапки, коми та літер.
Сума в копійках (наприклад, 12550 = 125.50 грн): 12550
Категорії:
  1 - food (їжа)
  2 - transport (транспорт)
  3 - study (навчання)
  4 - entertainment (розваги)
  5 - other (інше)
Категорія (номер або назва): 1
Опис (до 200 символів): Обід у їдальні
Витрату додано і збережено, id = 1.
```

Імпорт файла з помилками і коректного файла:

```text
Шлях до файла: data/import_with_errors.json
Імпорт не виконано, жодного запису не додано. Проблеми:
  - запис №2: дати 2026-02-30 не існує в календарі
  - запис №3: сума має бути додатним цілим числом копійок (отримано: "5000")
  - запис №4: сума має бути додатним цілим числом копійок (отримано: 125.5)
  - запис №5: немає поля 'amount_in_kopecks'

Шлях до файла: data/import_example.json
Імпортовано і збережено записів: 4.
ID   Дата           Сума, грн  Категорія      Опис
----------------------------------------------------------------------
2    2026-12-01        125.50  food           Продукти в супермаркеті
3    2026-12-01         30.00  transport      Проїзний на тиждень
4    2026-12-05        450.00  study          Підручник з Ruby
5    2026-12-10        450.00  entertainment  Квитки на концерт
```

Статистика:

```text
Кількість записів: 5
Загальна сума: 1181.00 грн

Сума за категоріями:
  food (їжа)                         251.00 грн
  transport (транспорт)               30.00 грн
  study (навчання)                   450.00 грн
  entertainment (розваги)            450.00 грн
  other (інше)                         0.00 грн

Найбільша витрата (450.00 грн), записів: 2
ID   Дата           Сума, грн  Категорія      Опис
----------------------------------------------------------------------
4    2026-12-05        450.00  study          Підручник з Ruby
5    2026-12-10        450.00  entertainment  Квитки на концерт
```

Пошкоджений файл даних при запуску:

```text
Помилка даних: файл '.../data/expenses.json' містить пошкоджений JSON: expected object key, got EOF at line 1 column 3
Файл не змінено. Виправте його або перенесіть в інше місце і запустіть програму знову.
```

Код завершення можна перевірити командою `echo $?` (у PowerShell — `$LASTEXITCODE`): тут він дорівнює `2`.

### Запуск

```bash
cd homework/lab05
ruby main.rb
```

---

## Лабораторна робота №6: Аналіз успішності студентів (CSV)

### Завдання
Розробити консольний застосунок для аналізу успішності студентів. Дані про студентів та їхні оцінки зберігаються у CSV-файлі.

Основні вимоги:
- зчитування студентів із CSV-файла (ім'я, предмет, оцінка від 0 до 100);
- виведення списку всіх студентів та їхніх оцінок;
- середній бал кожного студента;
- студенти з найвищим і найнижчим середнім балом;
- середній бал за кожним предметом;
- пошук студента за іменем;
- статистичний звіт зі збереженням у файл `report.txt`;
- інтерактивне консольне меню;
- додавання, редагування та видалення оцінок через меню зі збереженням змін у CSV-файлі.

Технічні вимоги: стандартна бібліотека CSV, розділення логіки на методи, обробка винятків через `begin/rescue`, валідація вхідних даних, обробка відсутнього, порожнього файла та файла з некоректними даними.

Приклад вхідних даних (`data/grades.csv`):

```csv
name,subject,grade
Ivan,Math,85
Maria,Math,92
Ivan,Physics,78
Maria,Physics,95
Oleg,Math,65
Oleg,Physics,70
```

### Структура програми

| Файл | Призначення |
|---|---|
| `main.rb` | точка входу: завантажує CSV, вирішує, що робити з помилками файла, запускає меню; лише тут `warn` і `exit` |
| `lib/errors.rb` | власні класи помилок |
| `lib/grade_record.rb` | клас `GradeRecord`: одна оцінка (ім'я, предмет, бал) і перевірка полів |
| `lib/grade_file.rb` | модуль `GradeFile`: читання і запис CSV |
| `lib/gradebook.rb` | клас `Gradebook`: журнал оцінок, середні бали, пошук, додавання, редагування, видалення |
| `lib/report.rb` | модуль `Report`: текст звіту по секціях і збереження у `report.txt` |
| `lib/menu.rb` | клас `Menu`: діалог з користувачем |
| `data/grades.csv` | журнал оцінок (приклад із завдання) |
| `data/grades_with_errors.csv` | приклад файла з некоректними рядками |

### Як виконано вимоги

**Бібліотека CSV.** Файл читається через `CSV.new(text, headers: true)`, тому значення беруться за назвою колонки: `row['grade']`. Порядок колонок не важливий, зайві колонки дозволені. Записується файл через `CSV.open(..., 'w')`: CSV сам бере значення в лапки, якщо в ньому є кома. Рядки вручну через `split(',')` не розбираються.

**Валідація** (`GradeRecord.check_name`, `check_subject`, `check_grade`, `parse_grade`) однакова і для рядків файла, і для введення з клавіатури:
- ім'я — до 50 символів, лише літери будь-якої абетки (`[[:alpha:]]`), слова розділяються одним пробілом, дефісом або апострофом: `Іван Петренко`, `Anna-Maria`;
- предмет — те саме, але дозволені й цифри: `Math 2`;
- оцінка — ціле число від 0 до 100. Усі поля CSV — рядки, тому оцінка перетворюється через `Integer(text, 10)`, а не `to_i`: `"abc".to_i` дає `0`, `"85.5".to_i` дає `85`, а `Integer` в обох випадках викидає `ArgumentError`;
- значень у рядку не може бути більше, ніж колонок: так ловиться оцінка з десятковою комою без лапок `Oleg,Math,85,5`.

**Стан файла при запуску:**

| Ситуація | Поведінка |
|---|---|
| файла немає | порожній журнал, файл створиться під час першого додавання оцінки |
| файл порожній | порожній журнал, заголовок з'явиться під час першого збереження |
| лише заголовок | коректний порожній журнал |
| немає потрібних колонок, пошкоджений CSV (незакрита лапка), не UTF-8 | «Помилка даних», код виходу `2`, файл не змінюється |
| файл не прочитати (немає прав, на місці файла папка) | «Помилка читання», код виходу `3` |
| частина рядків некоректна | програма показує всі такі рядки з номерами і питає, чи працювати без них. «n» — вихід з кодом `2`, файл не змінюється. «y» — робота з коректними рядками і попередження, що під час першого збереження некоректні рядки зникнуть з файла |

Порожні рядки у файлі пропускаються. Номер рядка в повідомленнях береться з `csv.lineno`, тому збігається з номером рядка в редакторі.

**Власні помилки і `begin/rescue`.** Усі помилки програми наслідуються від `StudentGrades::Error < StandardError`:
- `FileError` — файл не вдалося прочитати або записати; `MissingFileError` — файла немає;
- `DataError` — вміст файла некоректний; `EmptyFileError` — файл порожній;
- `ValidationError` — некоректне значення одного поля.

Низькорівневі винятки (`Errno::ENOENT`, `SystemCallError`, `CSV::MalformedCSVError`, `ArgumentError` від `Integer`) перетворюються на власні класи. Код у `lib/` лише викидає винятки, а повідомлення і `exit` робить `main.rb`. Конкретніші `rescue` стоять вище загальних: `EmptyFileError` перед `DataError`, `MissingFileError` перед `FileError`.

**Збереження змін.** Після кожного додавання, редагування й видалення весь журнал записується у CSV.
- Спочатку дані пишуться в тимчасовий файл, потім він перейменовується: якщо запис зламається посередині, старий файл залишиться цілим.
- `Gradebook#save_changes` спершу записує файл і лише після успіху замінює список у пам'яті. Якщо записати не вдалося, журнал залишається попереднім, а користувач бачить «Оцінку НЕ додано / змінено / видалено».
- Запис (`GradeRecord`) не змінюється після створення. Редагування створює новий запис через `with_grade`, а в списку замінюється саме обраний об'єкт (`equal?`), навіть якщо у студента дві однакові оцінки.

**Студенти та предмети.** Імена й предмети порівнюються без урахування регістру: «ivan» і «Ivan» — один студент. Під час додавання береться вже наявне написання, щоб у журналі не з'являлись «двійники». Студент може мати кілька оцінок з одного предмета.

**Статистика.**
- Середній бал рахується як `сума.to_f / кількість` (без `to_f` цілочисельне ділення дало б `81` замість `81.5`) і виводиться з двома цифрами після крапки.
- Якщо найвищий або найнижчий середній бал мають кілька студентів, показуються всі.
- Пошук знаходить студентів за частиною імені без урахування регістру: `iv` знайде `Ivan`.

**Звіт.** Модуль `Report` складає звіт із секцій: оцінки студентів, середні бали, найвищий і найнижчий бал, середні за предметами. Ці самі секції меню показує в консолі. Звіт перезаписує `report.txt` поруч із програмою (файл у `.gitignore`).

**Помилки введення.** Неправильний пункт меню — повідомлення, і меню показується знову. Некоректне значення — повідомлення, і програма питає те саме поле ще раз. Порожній рядок скасовує поточну дію. `Ctrl+C` і кінець введення не завершують програму аварійно.

**Інший файл журналу.** Шлях до CSV можна передати аргументом: `ruby main.rb data/grades_with_errors.csv`. Оскільки за наявності аргументів `gets` читає рядки з файла-аргументу, клавіатура читається явно через `$stdin.gets`.

### Реалізація

#### Точка входу (`homework/lab06/main.rb`)

```ruby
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
```

#### Власні помилки (`homework/lab06/lib/errors.rb`)

```ruby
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
```

#### Оцінка (`homework/lab06/lib/grade_record.rb`)

```ruby
require_relative 'errors'

module StudentGrades
  # Одна оцінка: студент, предмет, бал.
  # Поля лише для читання. Щоб змінити бал, створюємо новий запис (with_grade),
  # тому некоректний стан у записі з'явитися не може - усе перевіряється в initialize.
  class GradeRecord
    MIN_GRADE = 0
    MAX_GRADE = 100
    MAX_TEXT_LENGTH = 50

    # Ім'я: слова з літер (будь-якої абетки), між словами - один пробіл, дефіс або апостроф.
    # [[:alpha:]] - будь-яка літера, зокрема кирилиця: "Іван", "Anna-Maria", "Д'Артаньян"
    NAME_FORMAT = /\A[[:alpha:]]+([ '’ʼ-][[:alpha:]]+)*\z/

    # Предмет: те саме, але можна й цифри: "Math 2", "Web-3"
    # [[:alnum:]] - літера або цифра
    SUBJECT_FORMAT = /\A[[:alnum:]]+([ '’ʼ-][[:alnum:]]+)*\z/

    attr_reader :name, :subject, :grade

    def initialize(name:, subject:, grade:)
      @name = GradeRecord.check_name(name)
      @subject = GradeRecord.check_subject(subject)
      @grade = GradeRecord.check_grade(grade)
    end

    # Створює запис з рядка CSV. Усі поля CSV - рядки, тому оцінку перетворюємо в число
    def self.from_csv_row(row)
      GradeRecord.new(
        name: row['name'],
        subject: row['subject'],
        grade: GradeRecord.parse_grade(row['grade'])
      )
    end

    # Новий запис з тим самим студентом і предметом, але іншою оцінкою
    def with_grade(new_grade)
      GradeRecord.new(name: @name, subject: @subject, grade: new_grade)
    end

    # Масив для запису в CSV, у порядку колонок name,subject,grade
    def to_csv_row
      [@name, @subject, @grade]
    end

    # --- Перевірки полів ---
    # Кожна повертає коректне значення або викидає ValidationError.
    # Їх використовує і завантаження CSV, і меню під час введення.

    def self.check_name(value)
      check_text(value, NAME_FORMAT, "ім'я",
                 "лише літери; слова розділяються одним пробілом, дефісом або апострофом")
    end

    def self.check_subject(value)
      check_text(value, SUBJECT_FORMAT, 'предмет',
                 'літери та цифри; слова розділяються одним пробілом, дефісом або апострофом')
    end

    def self.check_grade(value)
      unless value.is_a?(Integer) && value.between?(MIN_GRADE, MAX_GRADE)
        raise ValidationError,
              "оцінка має бути цілим числом від #{MIN_GRADE} до #{MAX_GRADE} (отримано: #{value.inspect})"
      end

      value
    end

    # Текст з CSV або з клавіатури -> ціле число.
    # Integer(..., 10), а не to_i: "abc".to_i дає 0, "85.5".to_i дає 85,
    # а Integer в обох випадках викине ArgumentError
    def self.parse_grade(text)
      raise ValidationError, 'немає оцінки' if text.nil? || text.strip.empty?

      begin
        number = Integer(text, 10)
      rescue ArgumentError
        raise ValidationError, "оцінка має бути цілим числом (отримано: #{text.inspect})"
      end

      check_grade(number)
    end

    # Спільна перевірка для імені та предмета
    def self.check_text(value, format, field, rule)
      raise ValidationError, "немає поля «#{field}»" if value.nil?

      text = value.strip
      raise ValidationError, "поле «#{field}» порожнє" if text.empty?

      if text.length > MAX_TEXT_LENGTH
        raise ValidationError,
              "поле «#{field}» задовге: #{text.length} символів, максимум #{MAX_TEXT_LENGTH}"
      end

      unless format.match?(text)
        raise ValidationError, "некоректне поле «#{field}» #{text.inspect}: дозволено #{rule}"
      end

      text
    end
    private_class_method :check_text
  end
end
```

#### Робота з CSV (`homework/lab06/lib/grade_file.rb`)

```ruby
require 'csv'
require 'fileutils'
require_relative 'grade_record'
require_relative 'errors'

module StudentGrades
  # Читання і запис CSV-файла з оцінками.
  # Формат: перший рядок - заголовок name,subject,grade, далі по одній оцінці в рядку.
  module GradeFile
    HEADERS = %w[name subject grade].freeze

    # Повертає [записи, помилки]:
    #   записи  - масив коректних GradeRecord;
    #   помилки - масив текстів про некоректні рядки (з номером рядка у файлі).
    # Некоректний рядок не зупиняє читання - решту файла все одно читаємо,
    # а що з ним робити, вирішує точка запуску (main.rb).
    # Викидає MissingFileError / FileError, якщо файл не прочитати,
    # EmptyFileError / DataError, якщо файл не можна розібрати як таблицю оцінок.
    def self.read(path)
      text = read_text(path)
      raise EmptyFileError, "файл '#{path}' порожній" if text.strip.empty?

      records = []
      errors = []
      csv = CSV.new(text, headers: true)

      begin
        csv.each do |row|
          # порожні рядки у файлі пропускаємо (у них усі поля nil)
          next if row.fields.compact.empty?

          check_headers(csv.headers, path) # заголовок відомий після першого рядка
          line = csv.lineno                # номер рядка у файлі, рахуючи заголовок

          begin
            check_field_count(row)
            records << GradeRecord.from_csv_row(row)
          rescue ValidationError => e
            errors << "рядок #{line}: #{e.message}"
          end
        end
      rescue CSV::MalformedCSVError => e
        raise DataError, "файл '#{path}' містить пошкоджений CSV: #{e.message}"
      end

      # Файл лише із заголовком: рядків не було, тому перевіряємо заголовок тут
      check_headers(csv.headers, path)
      [records, errors]
    end

    # Записує всі оцінки у файл.
    # Спершу в тимчасовий файл, потім перейменовуємо: якщо запис зламається
    # посередині - старий файл залишиться цілим.
    def self.write(path, records)
      FileUtils.mkdir_p(File.dirname(path))
      temp_path = "#{path}.tmp"

      # CSV сам поставить лапки, якщо в значенні є кома
      CSV.open(temp_path, 'w', encoding: 'UTF-8') do |csv|
        csv << HEADERS
        records.each { |record| csv << record.to_csv_row }
      end

      File.rename(temp_path, path)
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося зберегти файл '#{path}': #{e.message}"
    end

    def self.read_text(path)
      # "bom|utf-8" - якщо файл збережено з BOM (Excel, Блокнот), Ruby його прибере
      text = File.read(path, encoding: 'bom|utf-8')
    rescue Errno::ENOENT
      raise MissingFileError, "файл '#{path}' не знайдено"
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося прочитати файл '#{path}': #{e.message}"
    else
      raise DataError, "файл '#{path}' не в кодуванні UTF-8" unless text.valid_encoding?

      text
    end

    # Потрібні колонки name, subject, grade (порядок не важливий, зайві колонки дозволені)
    def self.check_headers(headers, path)
      missing = HEADERS.select { |header| !headers.include?(header) }
      return if missing.empty?

      raise DataError,
            "у файлі '#{path}' немає колонок: #{missing.join(', ')}. " \
            "Перший рядок має бути заголовком: #{HEADERS.join(',')}"
    end

    # Значень у рядку не може бути більше, ніж колонок у заголовку.
    # Так ловимо, наприклад, дробову оцінку з комою без лапок: "Ivan,Math,85,5"
    # (CSV бачить чотири значення, а не оцінку 85,5)
    def self.check_field_count(row)
      return if row.fields.size <= row.headers.compact.size

      raise ValidationError, "забагато значень (#{row.fields.size}), очікується #{HEADERS.size}"
    end

    private_class_method :read_text, :check_headers, :check_field_count
  end
end
```

#### Журнал оцінок (`homework/lab06/lib/gradebook.rb`)

```ruby
require_relative 'grade_record'
require_relative 'grade_file'
require_relative 'errors'

module StudentGrades
  # Журнал оцінок: список записів, зміни зі збереженням у CSV і статистика.
  # Кожна зміна одразу записується у файл. Якщо записати не вдалося -
  # список у пам'яті залишається таким, як був.
  class Gradebook
    attr_reader :file_path

    def initialize(file_path, records)
      @file_path = file_path
      @records = records
    end

    def empty?
      @records.empty?
    end

    def count
      @records.size
    end

    # --- Студенти та предмети ---

    # Імена студентів за абеткою, без повторів.
    # uniq з блоком порівнює результат блоку: "Ivan" і "ivan" - один студент
    # (залишається написання, яке трапилось першим)
    def students
      @records.map { |record| record.name }.uniq { |name| name.downcase }.sort
    end

    def subjects
      @records.map { |record| record.subject }.uniq { |subject| subject.downcase }.sort
    end

    # Оцінки одного студента (ім'я без урахування регістру), за предметом
    def records_of(name)
      found = @records.select { |record| same_text?(record.name, name) }
      found.sort_by { |record| [record.subject, record.grade] }
    end

    # Пошук за частиною імені без урахування регістру: "iv" знайде "Ivan"
    def search(query)
      students.select { |name| name.downcase.include?(query.downcase) }
    end

    # --- Статистика ---

    # Середнє арифметичне оцінок (Float). Для порожнього списку - nil
    def average(records)
      return nil if records.empty?

      # to_f, бо 163 / 2 для цілих чисел дає 81, а потрібно 81.5
      records.map { |record| record.grade }.sum.to_f / records.size
    end

    # { "Ivan" => 81.5, "Maria" => 93.5, ... } за абеткою
    def student_averages
      result = {}
      students.each { |name| result[name] = average(records_of(name)) }
      result
    end

    # Усі оцінки з одного предмета (назва без урахування регістру)
    def records_for_subject(subject)
      @records.select { |record| same_text?(record.subject, subject) }
    end

    # { "Math" => 80.67, ... } за абеткою
    def subject_averages
      result = {}
      subjects.each { |subject| result[subject] = average(records_for_subject(subject)) }
      result
    end

    # Студенти з найвищим середнім балом. Якщо таких кілька - повертаємо всіх
    def best_students
      averages = student_averages
      return [] if averages.empty?

      best = averages.values.max
      averages.keys.select { |name| averages[name] == best }
    end

    def worst_students
      averages = student_averages
      return [] if averages.empty?

      worst = averages.values.min
      averages.keys.select { |name| averages[name] == worst }
    end

    # --- Зміни ---

    # Додає оцінку. Якщо студент або предмет уже є в журналі з іншим регістром
    # ("ivan" і "Ivan"), беремо наявне написання, щоб не з'явилось двох різних студентів.
    def add(name:, subject:, grade:)
      record = GradeRecord.new(
        name: existing_spelling(students, name),
        subject: existing_spelling(subjects, subject),
        grade: grade
      )

      save_changes(@records + [record])
      record
    end

    # Замінює оцінку в записі. Повертає новий запис
    def update(record, new_grade)
      new_record = record.with_grade(new_grade)

      # equal? - чи це той самий об'єкт, а не просто запис з такими самими значеннями.
      # Так змінюється саме обраний запис, навіть якщо у студента дві однакові оцінки
      new_records = @records.map do |item|
        item.equal?(record) ? new_record : item
      end

      save_changes(new_records)
      new_record
    end

    def delete(record)
      save_changes(@records.select { |item| !item.equal?(record) })
      record
    end

    private

    # Спершу записуємо файл, і лише після успіху замінюємо список у пам'яті.
    # Якщо GradeFile викине FileError - @records залишиться старим.
    # (Старий масив не змінюємо: +, map і select створюють нові масиви.)
    def save_changes(new_records)
      GradeFile.write(@file_path, new_records)
      @records = new_records
    end

    def same_text?(first, second)
      first.downcase == second.strip.downcase
    end

    def existing_spelling(list, value)
      found = list.find { |item| same_text?(item, value) }
      found || value
    end
  end
end
```

#### Звіт (`homework/lab06/lib/report.rb`)

```ruby
require_relative 'errors'

module StudentGrades
  # Текст звіту. Кожна секція - окремий метод, що повертає масив рядків.
  # Меню показує ці секції в консолі, а build збирає з них увесь звіт для report.txt.
  module Report
    NO_DATA = '  Даних немає: у журналі ще немає жодної оцінки.'.freeze

    def self.build(gradebook)
      lines = []
      lines << 'ЗВІТ ПРО УСПІШНІСТЬ СТУДЕНТІВ'
      lines << "Сформовано: #{Time.now.strftime('%d.%m.%Y %H:%M')}"
      lines << "Файл даних: #{gradebook.file_path}"
      lines << "Оцінок: #{gradebook.count}, студентів: #{gradebook.students.size}, " \
               "предметів: #{gradebook.subjects.size}"
      lines << ''
      lines << '1. Оцінки студентів'
      lines += students_section(gradebook, gradebook.students)
      lines << ''
      lines << '2. Середній бал студентів'
      lines += averages_section(gradebook)
      lines << ''
      lines << '3. Найвищий і найнижчий середній бал'
      lines += best_worst_section(gradebook)
      lines << ''
      lines << '4. Середній бал за предметами'
      lines += subjects_section(gradebook)
      lines.join("\n") + "\n"
    end

    # Записує звіт у файл (File.write перезаписує старий звіт - це нам і треба)
    def self.save(path, text)
      File.write(path, text)
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося зберегти звіт у '#{path}': #{e.message}"
    end

    # Оцінки переданих студентів, згруповані за студентом
    def self.students_section(gradebook, names)
      return [NO_DATA] if names.empty?

      lines = []
      names.each do |name|
        records = gradebook.records_of(name)
        lines << "  #{name} (середній бал #{number(gradebook.average(records))})"

        width = column_width(records.map { |record| record.subject })
        records.each do |record|
          lines << "    #{record.subject.ljust(width)} #{record.grade.to_s.rjust(3)}"
        end
      end
      lines
    end

    def self.averages_section(gradebook)
      averages = gradebook.student_averages
      return [NO_DATA] if averages.empty?

      width = column_width(averages.keys)
      averages.map do |name, value|
        count = gradebook.records_of(name).size
        "  #{name.ljust(width)} #{number(value).rjust(6)}  (оцінок: #{count})"
      end
    end

    def self.best_worst_section(gradebook)
      return [NO_DATA] if gradebook.empty?

      averages = gradebook.student_averages
      best = gradebook.best_students
      worst = gradebook.worst_students
      [
        "  Найвищий:  #{best.join(', ')} (#{number(averages[best.first])})",
        "  Найнижчий: #{worst.join(', ')} (#{number(averages[worst.first])})"
      ]
    end

    def self.subjects_section(gradebook)
      averages = gradebook.subject_averages
      return [NO_DATA] if averages.empty?

      width = column_width(averages.keys)
      averages.map do |subject, value|
        count = gradebook.records_for_subject(subject).size
        "  #{subject.ljust(width)} #{number(value).rjust(6)}  (оцінок: #{count})"
      end
    end

    # 81.5 -> "81.50": завжди дві цифри після крапки
    def self.number(value)
      format('%.2f', value)
    end

    # Ширина колонки = найдовший текст, але не менше 10 символів
    def self.column_width(texts)
      (texts.map { |text| text.length } + [10]).max
    end

    private_class_method :number, :column_width
  end
end
```

#### Меню (`homework/lab06/lib/menu.rb`)

```ruby
require_relative 'gradebook'
require_relative 'report'
require_relative 'errors'

module StudentGrades
  # Консольне меню: читає введення користувача і показує результати.
  # Розрахунки - у Gradebook, текст таблиць - у Report, тут лише діалог.
  class Menu
    YES_ANSWERS = %w[y yes т так].freeze
    NO_ANSWERS = %w[n no н ні].freeze

    def initialize(gradebook, report_path)
      @gradebook = gradebook
      @report_path = report_path
    end

    def run
      loop do
        puts
        puts '--- Головне меню ---'
        puts '1 - Усі студенти та оцінки'
        puts '2 - Середній бал студентів'
        puts '3 - Найвищий і найнижчий середній бал'
        puts '4 - Середній бал за предметами'
        puts '5 - Пошук студента за іменем'
        puts '6 - Додати оцінку'
        puts '7 - Редагувати оцінку'
        puts '8 - Видалити оцінку'
        puts '9 - Сформувати звіт у report.txt'
        puts '0 - Вихід'
        print 'Ваш вибір: '

        choice = read_line
        break if choice.nil? # кінець введення (Ctrl+Z / Ctrl+D)

        case choice
        when '1' then show_section('Усі студенти та оцінки',
                                   Report.students_section(@gradebook, @gradebook.students))
        when '2' then show_section('Середній бал студентів', Report.averages_section(@gradebook))
        when '3' then show_section('Найвищий і найнижчий середній бал',
                                   Report.best_worst_section(@gradebook))
        when '4' then show_section('Середній бал за предметами', Report.subjects_section(@gradebook))
        when '5' then run_action { search_student }
        when '6' then run_action { add_grade }
        when '7' then run_action { edit_grade }
        when '8' then run_action { delete_grade }
        when '9' then save_report
        when '0' then break
        else puts 'Немає такого пункту меню. Введіть число від 0 до 9.'
        end
      end

      puts 'До побачення!'
    end

    private

    # Виконує дію з блоку. Порожній рядок у будь-якому питанні скасовує дію
    def run_action
      yield
    rescue InputCancelled
      puts 'Дію скасовано.'
    end

    def show_section(title, lines)
      puts
      puts "--- #{title} ---"
      puts lines
    end

    # --- Пошук ---

    def search_student
      puts
      query = ask("Ім'я або його частина (порожній рядок - скасувати): ")
      names = @gradebook.search(query)

      if names.empty?
        puts "Студентів, чиє ім'я містить «#{query}», не знайдено."
        return
      end

      show_section("Знайдено студентів: #{names.size}", Report.students_section(@gradebook, names))
    end

    # --- Додавання, редагування, видалення ---

    def add_grade
      puts
      puts '--- Нова оцінка (порожній рядок - скасувати) ---'
      name = ask_valid("Ім'я студента: ") { |text| GradeRecord.check_name(text) }
      subject = ask_valid('Предмет: ') { |text| GradeRecord.check_subject(text) }
      grade = ask_grade('Оцінка (0-100): ')

      new_student = @gradebook.records_of(name).empty?
      record = @gradebook.add(name: name, subject: subject, grade: grade)

      puts "Новий студент #{record.name} доданий до журналу." if new_student
      puts "Оцінку додано і збережено: #{record.name}, #{record.subject}, #{record.grade}."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Оцінку НЕ додано: журнал залишився таким, як був до цієї дії.'
    end

    def edit_grade
      puts
      puts '--- Редагування оцінки (порожній рядок - скасувати) ---'
      record = choose_record
      return if record.nil?

      new_grade = ask_grade("Нова оцінка замість #{record.grade} (0-100): ")
      if new_grade == record.grade
        puts 'Оцінка не змінилась, зберігати нічого.'
        return
      end

      @gradebook.update(record, new_grade)
      puts "Оцінку змінено і збережено: #{record.name}, #{record.subject}: " \
           "#{record.grade} -> #{new_grade}."
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Оцінку НЕ змінено: журнал залишився таким, як був до цієї дії.'
    end

    def delete_grade
      puts
      puts '--- Видалення оцінки (порожній рядок - скасувати) ---'
      record = choose_record
      return if record.nil?

      unless confirm?("Видалити оцінку #{record.name}, #{record.subject}, #{record.grade}? (y/n): ")
        puts 'Видалення скасовано.'
        return
      end

      @gradebook.delete(record)
      puts 'Оцінку видалено, зміни збережено.'
    rescue FileError => e
      puts "Помилка: #{e.message}"
      puts 'Оцінку НЕ видалено: журнал залишився таким, як був до цієї дії.'
    end

    # Питає ім'я студента і номер його оцінки. Повертає обраний запис або nil
    def choose_record
      if @gradebook.empty?
        puts 'У журналі ще немає оцінок.'
        return nil
      end

      records = ask_student_records
      puts "Оцінки студента #{records.first.name}:"
      records.each_with_index do |record, index|
        puts "  #{index + 1}. #{record.subject} - #{record.grade}"
      end

      number = ask_number("Номер оцінки (1-#{records.size}): ", records.size)
      records[number - 1]
    end

    # Питає ім'я, поки не знайдеться студент з таким іменем
    def ask_student_records
      loop do
        name = ask("Ім'я студента: ")
        records = @gradebook.records_of(name)
        return records unless records.empty?

        puts "Студента «#{name}» немає. У журналі: #{@gradebook.students.join(', ')}."
      end
    end

    # --- Звіт ---

    def save_report
      text = Report.build(@gradebook)
      Report.save(@report_path, text)

      puts
      puts text
      puts "Звіт збережено у файл: #{@report_path}"
    rescue FileError => e
      puts "Помилка: #{e.message}"
    end

    # --- Введення ---

    # Рядок без крайніх пробілів, або nil, якщо введення закінчилось
    def read_line
      input = $stdin.gets
      return nil if input.nil?

      input.strip
    end

    # Питання, на яке потрібна відповідь. Порожній рядок або кінець введення - скасування
    def ask(prompt)
      print prompt
      input = read_line
      raise InputCancelled if input.nil? || input.empty?

      input
    end

    # Питає, поки перевірка з блоку не пройде. Блок повертає значення або
    # викидає ValidationError - тоді показуємо помилку і питаємо ще раз
    def ask_valid(prompt)
      loop do
        text = ask(prompt)
        begin
          return yield(text)
        rescue ValidationError => e
          puts "Помилка: #{e.message}."
        end
      end
    end

    def ask_grade(prompt)
      ask_valid(prompt) { |text| GradeRecord.parse_grade(text) }
    end

    # Номер від 1 до max
    def ask_number(prompt, max)
      loop do
        text = ask(prompt)
        return text.to_i if text.match?(/\A\d+\z/) && text.to_i.between?(1, max)

        puts "Помилка: введіть номер від 1 до #{max}."
      end
    end

    def confirm?(prompt)
      loop do
        answer = ask(prompt).downcase
        return true if YES_ANSWERS.include?(answer)
        return false if NO_ANSWERS.include?(answer)

        puts 'Введіть y (так) або n (ні).'
      end
    end
  end
end
```

### Приклад роботи

Звіт `report.txt` для прикладу із завдання:

```text
ЗВІТ ПРО УСПІШНІСТЬ СТУДЕНТІВ
Сформовано: 16.12.2026 15:34
Файл даних: .../homework/lab06/data/grades.csv
Оцінок: 6, студентів: 3, предметів: 2

1. Оцінки студентів
  Ivan (середній бал 81.50)
    Math        85
    Physics     78
  Maria (середній бал 93.50)
    Math        92
    Physics     95
  Oleg (середній бал 67.50)
    Math        65
    Physics     70

2. Середній бал студентів
  Ivan        81.50  (оцінок: 2)
  Maria       93.50  (оцінок: 2)
  Oleg        67.50  (оцінок: 2)

3. Найвищий і найнижчий середній бал
  Найвищий:  Maria (93.50)
  Найнижчий: Oleg (67.50)

4. Середній бал за предметами
  Math        80.67  (оцінок: 3)
  Physics     81.00  (оцінок: 3)
```

Додавання і редагування оцінки:

```text
--- Нова оцінка (порожній рядок - скасувати) ---
Ім'я студента: Ivan1
Помилка: некоректне поле «ім'я» "Ivan1": дозволено лише літери; слова розділяються одним пробілом, дефісом або апострофом.
Ім'я студента: ivan
Предмет: Math
Оцінка (0-100): 101
Помилка: оцінка має бути цілим числом від 0 до 100 (отримано: 101).
Оцінка (0-100): 90
Оцінку додано і збережено: Ivan, Math, 90.

--- Редагування оцінки (порожній рядок - скасувати) ---
Ім'я студента: Petro
Студента «Petro» немає. У журналі: Ivan, Maria, Oleg.
Ім'я студента: Oleg
Оцінки студента Oleg:
  1. Math - 65
  2. Physics - 70
Номер оцінки (1-2): 2
Нова оцінка замість 70 (0-100): 80
Оцінку змінено і збережено: Oleg, Physics: 70 -> 80.
```

Запуск з файлом, у якому є некоректні рядки (`ruby main.rb data/grades_with_errors.csv`):

```text
=== Аналіз успішності студентів ===
У файлі .../data/grades_with_errors.csv некоректних рядків: 6
  - рядок 3: оцінка має бути цілим числом від 0 до 100 (отримано: 920)
  - рядок 4: немає поля «ім'я»
  - рядок 5: оцінка має бути цілим числом (отримано: "abc")
  - рядок 6: забагато значень (4), очікується 3
  - рядок 7: некоректне поле «ім'я» "Oleg123": дозволено лише літери; слова розділяються одним пробілом, дефісом або апострофом
  - рядок 8: немає оцінки
Коректних оцінок: 2.
Можна працювати без некоректних рядків, але під час першого збереження змін
(додавання, редагування чи видалення оцінки) вони будуть видалені з файла.
Продовжити без них? (y/n): n
Роботу завершено, файл не змінено. Виправте рядки і запустіть програму знову.
```

### Запуск

```bash
cd homework/lab06
ruby main.rb
ruby main.rb data/grades_with_errors.csv
```

---

## Лабораторна робота №7: Обробка замовлень (Block, Proc, Lambda)

### Завдання
Розробити систему обробки замовлень інтернет-магазину з фільтрацією, знижками та статистикою.

Кожне замовлення містить `id`, `customer`, `amount`, `status` (`paid`, `pending`, `cancelled`) і `category` (`books`, `electronics`, `clothing`).

1. **Фільтрація.** Метод `filter_orders(orders)` приймає блок з умовою і повертає відповідні замовлення.
2. **Знижки.** Три лямбди: 10% для замовлень понад 1000, 5% для категорії `books`, 15% для `electronics`. Метод `apply_discount(order, rule)` застосовує передану лямбду і повертає оновлену копію замовлення.
3. **Обробка.** Метод `process_orders(orders, operation)` приймає Proc і виконує операцію для кожного замовлення.
4. **Статистика.** Кількість усіх замовлень, кількість оплачених, їхня загальна та середня вартість через `map`, `select`, `reduce`.

Обмеження: обов'язково використати Block, Proc і Lambda; не змінювати початкові дані; без сторонніх бібліотек; без дублювання логіки.

### Структура програми

| Файл | Призначення |
|---|---|
| `lib/orders.rb` | модуль `OrderProcessing`: `filter_orders`, правила знижок, `apply_discount`, `process_orders`, `statistics` |
| `main.rb` | початкові дані та демонстрація всіх можливостей |

### Як виконано вимоги

**Block — фільтрація.** `filter_orders` не знає, за якою умовою фільтрувати: умову передають блоком при виклику, а метод викликає його через `yield` всередині `select`. Без блоку метод викидає `ArgumentError`.

```ruby
OrderProcessing.filter_orders(ORDERS) { |order| order[:status] == 'paid' }
```

**Lambda — знижки.** Правило знижки — це лямбда, яка для замовлення повертає відсоток знижки (або `0`, якщо правило не підходить). Щоб не писати ту саму логіку тричі, усі три правила створює один метод `discount_rule(percent, condition)`, де `condition` — теж лямбда з умовою. `apply_discount` викликає правило через `rule.call(order)` і повертає новий хеш через `merge`: у ньому нова сума, початкова сума (`original_amount`) і відсоток знижки (`discount_percent`).

**Proc — обробка.** `process_orders` викликає `operation.call(order)` для кожного замовлення і повертає масив результатів. Готові операції: `DESCRIBE` (текстовий опис) і `PRINT` (виведення на екран). `PRINT` використовує `DESCRIBE`, а не повторює його код. Будь-яку іншу операцію можна передати власним `Proc.new { ... }` або лямбдою.

**Статистика.** Оплачені замовлення вибираються тим самим `filter_orders`. Далі `map` бере суми, `reduce` складає їх, а середнє дорівнює сумі, поділеній на кількість (для порожнього списку — `0`).

**Початкові дані не змінюються.** `select`, `map` і `merge` створюють нові масиви та хеші. Крім того, масив `ORDERS` і кожне замовлення заморожені (`freeze`): якби якийсь метод спробував їх змінити, Ruby викинув би `FrozenError`.

**Гроші в копійках.** `amount` — ціле число копійок (`120_000` = 1200.00 грн), як радили на лекції, щоб не було помилок округлення `Float`. Межа «понад 1000» — це `BIG_ORDER_LIMIT = 100_000` копійок. Знижка в копійках округлюється вниз.

**Чим Proc відрізняється від Lambda.** Лямбда перевіряє кількість аргументів, а Proc — ні: Proc, викликаний з одним аргументом замість двох, отримає `nil` замість другого, а лямбда викине `ArgumentError`. Тому правила знижок зроблено лямбдами: помилка у виклику правила одразу стане помітною. Також `return` у лямбді виходить лише з лямбди, а в Proc — з методу, де Proc створено.

### Реалізація

#### Обробка замовлень (`homework/lab07/lib/orders.rb`)

```ruby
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
```

#### Демонстрація (`homework/lab07/main.rb`)

```ruby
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
```

### Приклад роботи

```text

=== Усі замовлення ===
#1 Anna     electronics  paid         1200.00 грн
#2 Ivan     books        pending       450.50 грн
#3 Maria    clothing     paid         2500.00 грн
#4 Oleg     electronics  cancelled     800.00 грн
#5 Olena    books        paid          320.00 грн
#6 Petro    books        paid         1500.00 грн
#7 Sofia    electronics  pending       999.00 грн

=== Фільтр: оплачені (блок { status == "paid" }) ===
#1 Anna     electronics  paid         1200.00 грн
#3 Maria    clothing     paid         2500.00 грн
#5 Olena    books        paid          320.00 грн
#6 Petro    books        paid         1500.00 грн

=== Фільтр: electronics дорожче 1000 грн (блок з двома умовами) ===
#1 Anna     electronics  paid         1200.00 грн

=== Фільтр: замовлення клієнтів на літеру O ===
#4 Oleg     electronics  cancelled     800.00 грн
#5 Olena    books        paid          320.00 грн

=== Знижка: 10% для замовлень понад 1000 грн ===
#1 Anna     electronics  paid         1080.00 грн  (-10% від 1200.00 грн)
#2 Ivan     books        pending       450.50 грн
#3 Maria    clothing     paid         2250.00 грн  (-10% від 2500.00 грн)
#4 Oleg     electronics  cancelled     800.00 грн
#5 Olena    books        paid          320.00 грн
#6 Petro    books        paid         1350.00 грн  (-10% від 1500.00 грн)
#7 Sofia    electronics  pending       999.00 грн

=== Знижка: 5% для books ===
#1 Anna     electronics  paid         1200.00 грн
#2 Ivan     books        pending       427.98 грн  (-5% від 450.50 грн)
#3 Maria    clothing     paid         2500.00 грн
#4 Oleg     electronics  cancelled     800.00 грн
#5 Olena    books        paid          304.00 грн  (-5% від 320.00 грн)
#6 Petro    books        paid         1425.00 грн  (-5% від 1500.00 грн)
#7 Sofia    electronics  pending       999.00 грн

=== Знижка: 15% для electronics ===
#1 Anna     electronics  paid         1020.00 грн  (-15% від 1200.00 грн)
#2 Ivan     books        pending       450.50 грн
#3 Maria    clothing     paid         2500.00 грн
#4 Oleg     electronics  cancelled     680.00 грн  (-15% від 800.00 грн)
#5 Olena    books        paid          320.00 грн
#6 Petro    books        paid         1500.00 грн
#7 Sofia    electronics  pending       849.15 грн  (-15% від 999.00 грн)

=== Обробка: короткі описи (process_orders з власним Proc) ===
Anna - 1200.00 грн; Ivan - 450.50 грн; Maria - 2500.00 грн; Oleg - 800.00 грн; Olena - 320.00 грн; Petro - 1500.00 грн; Sofia - 999.00 грн

=== Обробка: лямбда теж підходить як операція ===
id замовлень: 1, 2, 3, 4, 5, 6, 7

=== Статистика ===
Усього замовлень:          7
Оплачених:                 4
Сума оплачених:            5520.00 грн
Середня сума оплаченого:   1380.00 грн

=== Статистика без замовлень (порожній список) ===
Усього замовлень:          0
Оплачених:                 0
Сума оплачених:            0.00 грн
Середня сума оплаченого:   0.00 грн

=== Різниця Proc і Lambda: кількість аргументів ===
Proc з одним аргументом:   a=1, b=nil  (відсутній параметр стає nil)
Lambda з одним аргументом: ArgumentError - wrong number of arguments (given 1, expected 2)
Тому правила знижок - лямбди: правило з неправильними аргументами одразу дасть помилку.

=== Перевірка початкових даних ===
Сума замовлення #1 у ORDERS: 1200.00 грн (без знижки)
ORDERS заморожений: true, кожне замовлення заморожене: true
```

### Запуск

```bash
cd homework/lab07
ruby main.rb
```

---

## Лабораторна робота №8: Валідація користувачів (Lambda, замикання)

### Завдання
Розробити універсальну систему перевірки даних користувачів: власні правила валідації, їх комбінування і звіт про знайдені помилки.

1. **Правила валідації (Lambda):** ім'я — рядок від 3 до 30 символів; вік — ціле число від 18 до 100; email — базова перевірка формату; пароль — мінімум 8 символів, хоча б одна цифра і велика літера.
2. **Універсальний валідатор** `validate(value, rules)`: перевіряє значення всіма правилами й повертає масив повідомлень про помилки.
3. **Власні правила:** `create_min_length_validator(length)` повертає лямбду, яка через замикання пам'ятає `length`.
4. **Валідація користувачів** `validate_user(user, validators)`: повертає Hash з помилками для кожного поля, наприклад `{ name: [], age: ["Вік повинен бути від 18 до 100"], email: ["Некоректний email"] }`.
5. **Обробка результатів** `process_users(users)`: приймає блок і передає в нього кожного користувача.
6. **Умовна валідація:** для користувачів молодше 21 року поле `parent_email` обов'язкове.

Обмеження: обов'язково Block, Proc і Lambda; хоча б одне правило через замикання; без сторонніх бібліотек; не зупиняти перевірку після першої помилки; не змінювати початкові дані.

### Структура програми

| Файл | Призначення |
|---|---|
| `lib/validation.rb` | модуль `UserValidation`: правила, фабрики правил, `validate`, `validate_user`, `process_users` |
| `main.rb` | 7 тестових користувачів і виведення звіту |

### Як виконано вимоги

**Правило — це лямбда.** Вона приймає значення і повертає `nil`, якщо все гаразд, або текст помилки. Тому правила складаються в масиви, а `validate` просто викликає всі підряд:

```ruby
rules.map { |rule| rule.call(value) }.compact
```

`map` викликає **кожне** правило, тож перевірка не зупиняється на першій помилці, а `compact` прибирає `nil` від правил без помилок. Наприклад, пароль `abc` отримує одразу три повідомлення: про довжину, цифру і велику літеру.

**Порожні поля.** Порожнє значення (`nil` або рядок з пробілів) перевіряє лише правило `REQUIRED`, а решта правил його пропускає. Так для відсутнього поля буде одна зрозуміла помилка «Поле обов'язкове», а не кілька.

**Замикання.** `create_min_length_validator(length)` створює лямбду всередині методу. Метод завершується, а лямбда й далі «пам'ятає» `length`, з яким її створили: `create_min_length_validator(3)` і `create_min_length_validator(10)` — два різні правила. Друге замикання, `create_format_validator(pattern, message)`, пам'ятає регулярний вираз і текст помилки. З нього зроблено правило email і два правила пароля (цифра, велика літера), тож перевірка «рядок відповідає шаблону» не дублюється.

**Типи.** Вік `"30"` (рядок) або `25.5` не проходить: потрібен саме `Integer`. Ім'я з одних пробілів вважається порожнім. Велика літера в паролі перевіряється через `[[:upper:]]`, тому підходить і кирилиця.

**`validate_user`** проходить по хешу `USER_VALIDATORS` (поле → масив правил) і збирає новий Hash поле → масив помилок.

**Умовна валідація.** `CONDITIONAL_VALIDATORS` — масив хешів `{ field:, condition:, rules: }`, де `condition` — лямбда, яка отримує всього користувача. Для `parent_email` умова «вік — ціле число менше 21». Якщо умова справджується, поле перевіряється правилами `REQUIRED` і `EMAIL_RULE`, інакше помилок для нього немає. Нову умову можна додати ще одним хешем, не змінюючи `validate_user`.

**Block і Proc.** `process_users` передає кожного користувача в блок через `yield` і повертає масив результатів блоку. У `main.rb` його викликано двічі:
- зі збереженим `Proc` (`process_users(USERS, &print_report)`, де `&` перетворює Proc на блок): він виводить звіт і повертає `true` або `false`, з чого рахується кількість правильних користувачів;
- зі звичайним блоком `do ... end`: він збирає імена користувачів з помилками.

**Початкові дані не змінюються.** Методи лише читають `user[...]` і створюють нові хеші й масиви. Масив `USERS` і кожен користувач заморожені (`freeze`): спроба їх змінити викинула б `FrozenError`.

**`return` у лямбді** виходить лише з самої лямбди (у правилах це ранній вихід для порожнього значення). У Proc `return` вийшов би з методу, де Proc створено, тому правила зроблено саме лямбдами.

### Реалізація

#### Валідація (`homework/lab08/lib/validation.rb`)

```ruby
# Універсальна система перевірки даних користувачів.
#
# Правило валідації - це лямбда: приймає значення і повертає
#   nil     - якщо значення правильне;
#   рядок   - текст помилки, якщо неправильне.
# Тому правила легко складати в масиви і перевіряти всі підряд.
#
# Порожнє значення (nil або рядок з пробілів) перевіряє лише правило REQUIRED.
# Решта правил порожнє значення пропускають - так для відсутнього поля
# буде одна зрозуміла помилка "Поле обов'язкове", а не п'ять різних.
#
# Нічого не змінюємо у вхідних даних: лише читаємо user[...] і створюємо нові хеші й масиви.
module UserValidation
  # Чи значення порожнє: nil або рядок, що складається з пробілів
  def self.blank?(value)
    value.nil? || (value.is_a?(String) && value.strip.empty?)
  end

  # ---------- 3. Власні правила через замикання (Closure) ----------

  # Повертає лямбду, яка перевіряє мінімальну довжину рядка.
  # Замикання: лямбда створюється всередині методу і "запам'ятовує" length.
  # Метод уже завершився, а лямбда й далі бачить те length, з яким її створили:
  # create_min_length_validator(8) і create_min_length_validator(3) - два різні правила.
  def self.create_min_length_validator(length)
    lambda do |value|
      return nil if blank?(value) # return у лямбді виходить лише з лямбди
      return 'Значення повинно бути рядком' unless value.is_a?(String)

      "Мінімум #{length} символів" if value.length < length
    end
  end

  # Ще одне правило-замикання: перевірка рядка регулярним виразом.
  # Запам'ятовує pattern і message, тому з одного методу виходять правила
  # для email, цифри в паролі, великої літери в паролі - без повторення коду.
  def self.create_format_validator(pattern, message)
    lambda do |value|
      return nil if blank?(value)

      message unless value.is_a?(String) && pattern.match?(value)
    end
  end

  # ---------- 1. Правила валідації (Lambda) ----------

  REQUIRED = ->(value) { "Поле обов'язкове" if blank?(value) }

  # Ім'я - рядок від 3 до 30 символів (крайні пробіли не рахуються)
  NAME_RULE = lambda do |value|
    return nil if blank?(value)
    return "Ім'я повинно бути рядком" unless value.is_a?(String)

    "Ім'я повинно містити від 3 до 30 символів" unless value.strip.length.between?(3, 30)
  end

  # Вік - ціле число від 18 до 100. "25" (рядок) і 25.5 не підходять
  AGE_RULE = lambda do |value|
    return nil if blank?(value)
    return 'Вік повинен бути цілим числом' unless value.is_a?(Integer)

    'Вік повинен бути від 18 до 100' unless value.between?(18, 100)
  end

  # Email - базова перевірка: щось@щось.щось, без пробілів і другого @
  EMAIL_RULE = create_format_validator(/\A[^@\s]+@[^@\s]+\.[^@\s]+\z/, 'Некоректний email')

  # Пароль - кілька правил, щоб показати ВСІ проблеми одразу, а не лише першу.
  # [[:upper:]] - велика літера будь-якої абетки, зокрема кирилиці
  PASSWORD_RULES = [
    create_min_length_validator(8),
    create_format_validator(/\d/, 'Пароль повинен містити хоча б одну цифру'),
    create_format_validator(/[[:upper:]]/, 'Пароль повинен містити хоча б одну велику літеру')
  ].freeze

  # Набір правил для кожного поля користувача
  USER_VALIDATORS = {
    name: [REQUIRED, NAME_RULE],
    age: [REQUIRED, AGE_RULE],
    email: [REQUIRED, EMAIL_RULE],
    password: [REQUIRED] + PASSWORD_RULES
  }.freeze

  # ---------- 6. Умовна валідація ----------

  # Правила, які діють лише за певної умови. condition - лямбда, що отримує
  # всього користувача і вирішує, чи потрібно перевіряти поле.
  # Нову умову додаємо ще одним хешем у масив, не змінюючи validate_user.
  CONDITIONAL_VALIDATORS = [
    {
      field: :parent_email,
      # молодше 21 року - потрібен email батьків
      condition: ->(user) { user[:age].is_a?(Integer) && user[:age] < 21 },
      rules: [REQUIRED, EMAIL_RULE]
    }
  ].freeze

  # ---------- 2. Універсальний валідатор ----------

  # Перевіряє значення ВСІМА правилами (не зупиняється на першій помилці)
  # і повертає масив повідомлень про помилки. Порожній масив - помилок немає.
  # map збирає результати всіх правил, compact прибирає nil (правила без помилок).
  def self.validate(value, rules)
    rules.map { |rule| rule.call(value) }.compact
  end

  # ---------- 4. Валідація користувачів ----------

  # Повертає новий Hash: поле => масив помилок цього поля.
  def self.validate_user(user, validators = USER_VALIDATORS, conditional = CONDITIONAL_VALIDATORS)
    errors = {}

    validators.each do |field, rules|
      errors[field] = validate(user[field], rules)
    end

    # умовне поле перевіряється лише тоді, коли його умова справджується
    conditional.each do |item|
      field = item[:field]
      errors[field] = item[:condition].call(user) ? validate(user[field], item[:rules]) : []
    end

    errors
  end

  # Чи немає жодної помилки в результаті validate_user
  def self.valid?(errors)
    errors.values.all? { |messages| messages.empty? }
  end

  # ---------- 5. Обробка результатів (Block) ----------

  # Передає в блок кожного користувача і повертає масив результатів блоку.
  # Що робити з користувачем - вирішує блок.
  def self.process_users(users)
    raise ArgumentError, 'process_users потребує блок' unless block_given?

    users.map { |user| yield(user) }
  end
end
```

#### Демонстрація (`homework/lab08/main.rb`)

```ruby
# Лабораторна робота 8: універсальна система перевірки даних користувачів
# Block, Proc, Lambda і замикання. Запуск: ruby main.rb

require_relative 'lib/validation'

# Початкові дані. freeze забороняє їх змінювати: якщо якийсь метод спробує
# змінити користувача чи масив, Ruby викине FrozenError
USERS = [
  { name: 'Anna Kovalenko', age: 25, email: 'anna@example.com', password: 'Secret123' },
  { name: 'Ivan', age: 19, email: 'ivan@school.ua', password: 'Qwerty2026',
    parent_email: 'mama@example.com' },
  { name: 'Ol', age: 16, email: 'oleg-at-mail.com', password: 'abc' },
  { name: 'Maria', age: 20, email: 'maria@uni.edu', password: 'password', parent_email: 'tato@' },
  { name: '   ', age: '30', email: 'test@test', password: 'ДовгийПароль1' },
  { name: 'Petro Petrenko', age: 101, password: 'NoDigitsHere' },
  { name: 'Sofia', age: 45, email: 'sofia@mail.com', password: 'Sofia2000' }
].map { |user| user.freeze }.freeze

FIELD_NAMES = {
  name: "Ім'я",
  age: 'Вік',
  email: 'Email',
  password: 'Пароль',
  parent_email: 'Email батьків'
}.freeze

# Proc для виведення звіту про одного користувача.
# Його передаємо в process_users замість блоку: &print_report перетворює Proc на блок
print_report = Proc.new do |user|
  errors = UserValidation.validate_user(user)
  title = UserValidation.blank?(user[:name]) ? '(без імені)' : user[:name].strip

  puts
  if UserValidation.valid?(errors)
    puts "#{title}: усі дані правильні"
  else
    puts "#{title}: знайдено помилки"
    errors.each do |field, messages|
      next if messages.empty?

      puts "  #{FIELD_NAMES[field]}: #{messages.join('; ')}"
    end
  end

  UserValidation.valid?(errors) # результат для підрахунку правильних
end

puts '=== Перевірка користувачів ==='
results = UserValidation.process_users(USERS, &print_report)

puts
puts "Правильних користувачів: #{results.count(true)} з #{USERS.size}"

# Той самий process_users зі звичайним блоком: збираємо імена користувачів з помилками
names_with_errors = UserValidation.process_users(USERS) do |user|
  user[:name].to_s.strip unless UserValidation.valid?(UserValidation.validate_user(user))
end
puts "З помилками: #{names_with_errors.compact.map { |name| name.empty? ? '(без імені)' : name }.join(', ')}"

# ---------- Результат validate_user як Hash (у форматі з завдання) ----------

puts
puts '=== Результат validate_user для користувача Ol ==='
p UserValidation.validate_user(USERS[2])

# ---------- Універсальний validate і замикання ----------

puts
puts '=== validate з власним набором правил ==='
min3 = UserValidation.create_min_length_validator(3)
min10 = UserValidation.create_min_length_validator(10)
# min3 і min10 - різні лямбди: кожна пам'ятає своє length
p UserValidation.validate('Ruby', [min3, min10])
p UserValidation.validate('abc', [UserValidation::REQUIRED] + UserValidation::PASSWORD_RULES)

# ---------- Перевірка початкових даних ----------

puts
puts '=== Перевірка початкових даних ==='
puts "USERS заморожений: #{USERS.frozen?}, кожен користувач заморожений: " \
     "#{USERS.all? { |user| user.frozen? }}"
puts "Ім'я третього користувача не змінилось: #{USERS[2][:name].inspect}"
```

### Приклад роботи

```text
=== Перевірка користувачів ===

Anna Kovalenko: усі дані правильні

Ivan: усі дані правильні

Ol: знайдено помилки
  Ім'я: Ім'я повинно містити від 3 до 30 символів
  Вік: Вік повинен бути від 18 до 100
  Email: Некоректний email
  Пароль: Мінімум 8 символів; Пароль повинен містити хоча б одну цифру; Пароль повинен містити хоча б одну велику літеру
  Email батьків: Поле обов'язкове

Maria: знайдено помилки
  Пароль: Пароль повинен містити хоча б одну цифру; Пароль повинен містити хоча б одну велику літеру
  Email батьків: Некоректний email

(без імені): знайдено помилки
  Ім'я: Поле обов'язкове
  Вік: Вік повинен бути цілим числом
  Email: Некоректний email

Petro Petrenko: знайдено помилки
  Вік: Вік повинен бути від 18 до 100
  Email: Поле обов'язкове
  Пароль: Пароль повинен містити хоча б одну цифру

Sofia: усі дані правильні

Правильних користувачів: 3 з 7
З помилками: Ol, Maria, (без імені), Petro Petrenko

=== Результат validate_user для користувача Ol ===
{name: ["Ім'я повинно містити від 3 до 30 символів"], age: ["Вік повинен бути від 18 до 100"], email: ["Некоректний email"], password: ["Мінімум 8 символів", "Пароль повинен містити хоча б одну цифру", "Пароль повинен містити хоча б одну велику літеру"], parent_email: ["Поле обов'язкове"]}

=== validate з власним набором правил ===
["Мінімум 10 символів"]
["Мінімум 8 символів", "Пароль повинен містити хоча б одну цифру", "Пароль повинен містити хоча б одну велику літеру"]

=== Перевірка початкових даних ===
USERS заморожений: true, кожен користувач заморожений: true
Ім'я третього користувача не змінилось: "Ol"
```

### Запуск

```bash
cd homework/lab08
ruby main.rb
```

---

## Лабораторна робота №9: EventBus — система обробки подій

### Завдання
Розробити систему обробки подій (EventBus) з підпискою на події, фільтрацією, middleware, обробкою помилок і збором статистики.

1. **EventBus:** `subscribe(event, &block)` реєструє обробник і повертає унікальний ID; `publish(event, payload)` викликає всі обробники в порядку реєстрації; `unsubscribe(event, id)` видаляє обробник.
2. **Middleware:** `use(middleware)` реєструє Proc/Lambda, яка отримує `payload` і `next_handler` і може змінити дані, передати їх далі або зупинити обробку. Порядок виконання зберігається.
3. **Фільтрація:** `add_filter(event, predicate)` реєструє Lambda. Якщо хоча б один фільтр повертає `false`, подія не обробляється.
4. **Обробка помилок:** `on_error(&block)` — обробник отримує назву події, помилку та ID підписника. Помилка одного підписника не зупиняє інших.
5. **Замикання:** `create_rate_limiter(limit)` повертає Lambda з внутрішнім лічильником, що дозволяє не більше `limit` публікацій за весь час роботи програми.
6. **Статистика:** `stats` повертає кількість опублікованих подій, успішних викликів обробників, помилок і відхилених подій (через Enumerable).

Обмеження: без сторонніх бібліотек; обов'язково Block, Proc, Lambda і Closure; без глобальних змінних; дотримуватися порядку middleware; уникати дублювання коду.

### Структура програми

| Файл | Призначення |
|---|---|
| `lib/event_bus.rb` | клас `EventBus` і `EventBus.create_rate_limiter` |
| `main.rb` | демонстрація: middleware, фільтри, обмежувач, помилки, відписка, статистика |

### Як виконано вимоги

**Шлях події в `publish`:**
1. **Фільтри події.** Перевіряються через `all?`, який зупиняється на першому `false`. Тому решта фільтрів, зокрема обмежувач, для вже відхиленої події не викликаються і не витрачають свій ліміт. Результат — `:rejected`.
2. **Middleware** у порядку реєстрації. Кожен вирішує, чи викликати `next_handler.call(payload)`. Якщо не викликав, результат — `:stopped`.
3. **Підписники** в порядку реєстрації. Результат — `:delivered`.

`publish` повертає один із цих статусів. Якщо помилка сталася в самому middleware, повертається `:failed`.

**Порядок middleware.** Ланцюжок будується з кінця за допомогою `reduce`: останній middleware загортає фінальний крок (виклик підписників), передостанній загортає його і так далі. Тому викликаються вони в порядку реєстрації:

```ruby
@middlewares.reverse.reduce(final_step) do |next_handler, middleware|
  ->(data) { middleware.call(data, next_handler) }
end
```

**Зміна даних у middleware.** Middleware передає далі новий хеш (`payload.merge(source: 'web')`), а не змінює старий, тож дані, з якими викликали `publish`, лишаються незмінними. У демонстрації payload заморожений (`freeze`), і програма показує, що він не змінився.

**Помилки.** Кожен підписник викликається у власному `begin/rescue`. Помилка записується в журнал і передається всім обробникам `on_error`: назва події, помилка, ID підписника (для помилки в middleware — `nil`). Інші підписники продовжують працювати. Якщо `on_error` не задано, програма пише попередження через `warn`.

**Замикання.**
- `create_rate_limiter(limit)`: лічильник `count` — локальна змінна методу. Метод завершився, а повернена лямбда й далі бачить і збільшує його при кожному виклику. У кожного обмежувача свій лічильник, а глобальні змінні не потрібні.
- `publish`: лямбда `final_step` змінює локальну змінну `delivered`, і з неї видно, чи дійшла подія до підписників, чи її зупинив middleware.

**Block, Proc, Lambda:**
- блоки — обробники `subscribe` і `on_error` (`&block` зберігає блок як Proc);
- Proc — middleware-логер у `main.rb`;
- Lambda — фільтри, інші middleware, обмежувач і фінальний крок ланцюжка.

**Статистика (Enumerable).** Кожна подія записується в журнал `@event_log` зі статусом, а кожен виклик підписника — у `@call_log` з позначкою успіху. `stats` рахує все через `count` з блоком, `map` і `tally`: опубліковані, доставлені, відхилені, зупинені, успішні виклики, помилки, а також кількість публікацій кожної події.

**Без дублювання.**
- Один метод `list_for` дає список і підписників, і фільтрів події.
- Один `report_error` обробляє помилки підписників і middleware.
- Один `count_events` рахує події з будь-яким статусом.

**Перевірка аргументів.** Подія — непорожній рядок або символ (`'user_registered'` і `:user_registered` — та сама подія). `subscribe` і `on_error` без блоку, а також middleware чи фільтр, що не є Proc, дають `ArgumentError`. Відписка під час публікації не ламає цикл, бо підписники перебираються з копії списку.

### Реалізація

#### EventBus (`homework/lab09/lib/event_bus.rb`)

```ruby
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
```

#### Демонстрація (`homework/lab09/main.rb`)

```ruby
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
```

### Приклад роботи

```text

=== Звичайне замовлення: middleware по черзі, потім усі підписники ===

publish(:order_created, {id: 1, customer: "Anna", amount: 500})
  [middleware 1: логер] отримано {id: 1, customer: "Anna", amount: 500}
  [middleware 3: доповнення] додаю source: "web"
  [підписник: email] лист для Anna: замовлення на 500 грн (web)
  [підписник: склад] резервуємо товари для замовлення #1
  [підписник: аналітика] записано замовлення #1
  -> результат: delivered
Початковий payload не змінився: {id: 1, customer: "Anna", amount: 500}

=== Помилка одного підписника не зупиняє інших ===

publish(:order_created, {id: 2, customer: "Ivan", amount: 2500})
  [middleware 1: логер] отримано {id: 2, customer: "Ivan", amount: 2500}
  [middleware 3: доповнення] додаю source: "web"
  [підписник: email] лист для Ivan: замовлення на 2500 грн (web)
  [помилка] подія order_created, підписник #2: KeyError: немає поля :warehouse
  [підписник: аналітика] записано замовлення #2
  -> результат: delivered

=== Фільтр: від'ємна сума - подію відхилено ===

publish(:order_created, {id: 3, customer: "Oleg", amount: -10})
  -> результат: rejected

=== Middleware зупиняє тестову подію ===

publish(:order_created, {id: 4, customer: "Test", amount: 100, test: true})
  [middleware 1: логер] отримано {id: 4, customer: "Test", amount: 100, test: true}
  [middleware 2: перевірка] тестова подія - обробку зупинено
  -> результат: stopped

=== Rate limiter (замикання): не більше 2 реєстрацій ===

publish(:user_registered, {name: "Maria"})
  [middleware 1: логер] отримано {name: "Maria"}
  [middleware 3: доповнення] додаю source: "web"
  [підписник: вітання] вітаємо, Maria!
  -> результат: delivered

publish(:user_registered, {name: "Petro"})
  [middleware 1: логер] отримано {name: "Petro"}
  [middleware 3: доповнення] додаю source: "web"
  [підписник: вітання] вітаємо, Petro!
  -> результат: delivered

publish(:user_registered, {name: "Sofia"})
  -> результат: rejected

=== Відписка: email-підписник більше не отримує подій ===
unsubscribe(:order_created, 1) -> true
повторно -> false

publish(:order_created, {id: 5, customer: "Olena", amount: 300})
  [middleware 1: логер] отримано {id: 5, customer: "Olena", amount: 300}
  [middleware 3: доповнення] додаю source: "web"
  [підписник: склад] резервуємо товари для замовлення #5
  [підписник: аналітика] записано замовлення #5
  -> результат: delivered

=== Подія без підписників ===

publish(:payment_failed, {order_id: 5})
  [middleware 1: логер] отримано {order_id: 5}
  [middleware 3: доповнення] додаю source: "web"
  -> результат: delivered

=== Статистика ===
Опубліковано подій:        9
Доставлено підписникам:    6
Відхилено фільтрами:       2
Зупинено middleware:       1
Успішних викликів:         9
Помилок:                   1
За подіями:                {order_created: 5, user_registered: 3, payment_failed: 1}

=== Неправильне використання API ===
ArgumentError: subscribe потребує блок-обробник
ArgumentError: middleware має бути Proc або Lambda
ArgumentError: назва події має бути непорожнім рядком або символом (отримано: "")
ArgumentError: limit має бути цілим числом >= 0 (отримано: -1)
```

### Запуск

```bash
cd homework/lab09
ruby main.rb
```

---

**Останнє оновлення:** 21.12.2026
