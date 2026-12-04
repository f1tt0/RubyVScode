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
