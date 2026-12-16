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
