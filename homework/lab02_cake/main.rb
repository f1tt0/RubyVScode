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