# Стек технологій програмування — Ruby

## Інформація про студента

- **Студент:** Мірошніченко Олександр
- **Група:** КС-31
- **Навчальний рік:** 2026–2027
- **Мова програмування:** Ruby

## Про репозиторій

Цей репозиторій містить лабораторні та практичні роботи, виконані в межах дисципліни «Стек технологій програмування».

Кожна лабораторна робота розміщується в окремій директорії.

## Прогрес виконання

| № | Назва роботи | Статус | Посилання |
|---|---|---|---|
| 1 | Основи Ruby | ✅ Виконано | [lab01](./homework/lab01) |
| 2 | Умовні конструкції та цикли | ✅ Виконано | [lab02_cake](./homework/lab02_cake) |
| 3 | Масиви та хеші | ⬜ Не розпочато | — |
| 4 | Методи та блоки | ⬜ Не розпочато | — |
| 5 | Основи ООП | ⬜ Не розпочато | — |
| 6 | Класи та успадкування | ⬜ Не розпочато | — |

## Структура репозиторію

```text
.
├── README.md
└── homework/
    ├── lab01/
    │   ├── words.rb
    │   ├── guess_number.rb
    │   └── game_rock_paper_scissors.rb
    ├── lab02_cake/
    │   └── main.rb
    └── lab03/
```  
---

## Лабораторна робота №1: Основи Ruby

Лабораторна робота складається з трьох завдань.

### Завдання 1. Статистика слів (`homework/lab01/words.rb`)

Користувач вводить рядок тексту. Метод `word_stats(text)`:
- підраховує кількість слів;
- знаходить найдовше слово;
- підраховує кількість унікальних слів (без урахування регістру).

```ruby
def self.word_stats(text)
  words = text.split
  total_words = words.size
  longest_word = words.max_by { |word| word.length }
  unique_count = words.map(&:downcase).uniq.size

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

### Реалізація (`lab02/main.rb`)

```ruby
# 1. парсинг торта: визначаємо розміри та координати родзинок
def parse_cake(cake_str)
  rows = cake_str.strip.split("\n").map(&:strip)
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

  # ВИБИРАЄМО ЯК ХОЧИМУ РОЗРІЗАТИ ТОРТ, ГОРИЗОНТАЛЬНО АБО ВЕРТИКАЛЬНО, СКРИВАЕМО ІНШИЙ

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
  rows = cake_str.strip.split("\n").map(&:strip)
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
