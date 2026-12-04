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
