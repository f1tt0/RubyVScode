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
