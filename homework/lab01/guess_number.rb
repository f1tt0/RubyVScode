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
