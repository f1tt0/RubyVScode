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
