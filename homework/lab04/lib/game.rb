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
