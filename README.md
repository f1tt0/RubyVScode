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
| 2 | Умовні конструкції та цикли | ✅ Виконано | [lab02_cake](./homework/lab02_cake) |
| 3 | Гра «Судоку» | ✅ Виконано | [lab03](./homework/lab03) |
| 4 | Гра «Морський бій» | ✅ Виконано | [lab04](./homework/lab04) |
| 5 | Основи ООП | 🚧 **У процесі** | — |
| 6 | Класи та успадкування | ⬜ Не розпочато | — |

### Позначення статусів

- ⬜ **Не розпочато** — робота ще не виконувалася.
- 🚧 **У процесі** — робота виконується.
- ✅ **Виконано** — усі вимоги реалізовано, робота готова до перевірки.
- 🔄 **Потребує доопрацювання** — необхідні виправлення.

## 📁 Структура репозиторію

```text
RubyVScode/
├── README.md
└── homework/
    ├── lab01/
    │   ├── words.rb
    │   ├── guess_number.rb
    │   └── game_rock_paper_scissors.rb
    ├── lab02_cake/
    │   └── main.rb
    ├── lab03/
    │   └── main.rb
    └── lab04/
        ├── main.rb
        └── lib/
            ├── board.rb
            ├── computer_player.rb
            ├── coordinates.rb
            ├── errors.rb
            ├── game.rb
            ├── menu.rb
            ├── ship.rb
            └── statistics.rb
```

Кожна лабораторна робота знаходиться в окремій директорії всередині `homework/`.

## 🚀 Як запустити програму

Переконайтеся, що Ruby встановлено:

```bash
ruby --version
```

Команди запуску для кожної роботи:

| № | Команди |
|---|---|
| 1 | `cd homework/lab01`<br>`ruby words.rb`<br>`ruby guess_number.rb`<br>`ruby game_rock_paper_scissors.rb` |
| 2 | `cd homework/lab02_cake`<br>`ruby main.rb` |
| 3 | `cd homework/lab03`<br>`ruby main.rb` |
| 4 | `cd homework/lab04`<br>`ruby main.rb` |


## 📚 Опис лабораторних робіт

## Лабораторна робота №1: Основи Ruby

Лабораторна робота складається з трьох завдань.

### Завдання 1. Статистика слів (`homework/lab01/words.rb`)

Користувач вводить рядок тексту. Метод `word_stats(text)`:
- підраховує кількість слів;
- знаходить найдовше слово;
- підраховує кількість унікальних слів (без урахування регістру).

```ruby
def word_stats(text)
  words = text.split
  total_words = words.size
  longest_word = words.max_by { |word| word.length }
  unique_count = words.map { |word| word.downcase }.uniq.size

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

  def initialize
    @secret = rand(MIN..MAX)
    @attempts = 0
  end

  def play_game
    puts "Гра «Вгадай число»"
    puts "Я загадав число від #{MIN} до #{MAX}. Спробуй вгадати!"

    loop do
      print "Твоє припущення: "
      input = gets
      break puts("\nГру завершено.") if input.nil?

      input = input.strip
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

  def initialize
    @user_wins = 0
    @computer_wins = 0
    @draws = 0
    @rounds = 0
  end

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

      user = CHOICES[input.to_i - 1]
      computer = CHOICES.sample

      puts user
      puts "Вибір комп'ютера: #{computer}"

      play_round(user, computer)
      show_stats
    end

    puts "\nДякую за гру!"
    show_stats
  end

  private

  def play_round(user, computer)
    @rounds += 1

    if user == computer
      @draws += 1
      puts "Нічия!"
    elsif BEATS[user] == computer
      @user_wins += 1
      puts "Ви перемогли!"
    else
      @computer_wins += 1
      puts "Комп'ютер переміг!"
    end
  end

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

### Реалізація (`homework/lab02_cake/main.rb`)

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
- виводить поле в консоль (`.` — порожня клітинка);
- дозволяє вибрати рядок, стовпець і число;
- перевіряє хід за правилами гри та забороняє змінювати початкові числа;
- повідомляє про некоректне введення;
- перевіряє перемогу після кожного ходу;
- дозволяє достроково завершити гру.

Поле зберігається у двовимірному масиві, логіка розділена на окремі методи. Сторонні бібліотеки не використовуються.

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

SIZE = 4
BLOCK = 2

# Початкове поле (0 - порожня клітинка)
START_BOARD = [
  [1, 0, 0, 4],
  [0, 4, 1, 0],
  [2, 0, 0, 3],
  [0, 3, 2, 0]
]

# Правильний розв'язок (для перевірки, що поле задане коректно)
# 1 2 | 3 4
# 3 4 | 1 2
# ----+----
# 2 1 | 4 3
# 4 3 | 2 1

# 1. Створює копію поля, щоб не змінювати START_BOARD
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
def fixed_cell?(row, col)
  START_BOARD[row][col] != 0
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

# 7. Перевіряє хід. Повертає текст помилки або nil, якщо хід правильний
def check_move(board, row, col, num)
  return "Цю клітинку змінювати не можна - це початкове число." if fixed_cell?(row, col)
  return nil if num == 0 # 0 - очистити клітинку
  return "Число #{num} вже є в рядку #{row + 1}." if in_row?(board, row, col, num)
  return "Число #{num} вже є в стовпці #{col + 1}." if in_col?(board, row, col, num)
  return "Число #{num} вже є в цьому блоці 2x2." if in_block?(board, row, col, num)

  nil
end

# 8. Перевіряє перемогу: усі клітинки заповнені і правила не порушені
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

# 9. Розбирає введений рядок "рядок стовпець число".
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

# 10. Виводить підказку з командами
def print_help
  puts "Команди:"
  puts "  рядок стовпець число  - зробити хід, наприклад: 1 2 3"
  puts "  рядок стовпець 0      - очистити клітинку"
  puts "  u                     - скасувати останній хід"
  puts "  h                     - показати цю довідку"
  puts "  q                     - завершити гру"
end

# 11. Виводить статистику
def print_stats(moves, errors)
  puts "Ходів: #{moves}, помилок: #{errors}"
end

# 12. Скасовує останній хід
def undo_move(board, history)
  if history.empty?
    puts "Немає ходів для скасування."
    return
  end

  row, col, old_value = history.pop
  board[row][col] = old_value
  puts "Останній хід скасовано."
end

# 13. Головний цикл гри
def play
  board = copy_board(START_BOARD)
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
    error = check_move(board, row, col, num)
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
1 | 1 . | . 4 |
2 | . 4 | 1 . |
  +-----+-----+
3 | 2 . | . 3 |
4 | . 3 | 2 . |
  +-----+-----+

Ваш хід: 1 1 2
Помилка: Цю клітинку змінювати не можна - це початкове число.
Ваш хід: 1 2 3
Помилка: Число 3 вже є в стовпці 2.
Ваш хід: abc
Помилка: некоректне введення. Введіть три числа: рядок (1-4), стовпець (1-4), число (0-4).
...
Вітаємо! Ви правильно заповнили поле!
Ходів: 9, помилок: 4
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

**Останнє оновлення:** 04.12.2026
