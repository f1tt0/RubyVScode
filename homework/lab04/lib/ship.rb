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
