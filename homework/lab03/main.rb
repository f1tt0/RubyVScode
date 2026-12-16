# Гра «Судоку» 4x4
# Поле 4x4 поділене на чотири блоки 2x2.
# Порожня клітинка позначається нулем, на екрані виводиться як "."
# Кожна гра починається з нового випадкового поля.

SIZE = 4
BLOCK = 2
EMPTY_CELLS = 8 # скільки клітинок залишити порожніми для гравця

# 1. Створює копію поля, щоб не змінювати початкове поле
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
def fixed_cell?(start_board, row, col)
  start_board[row][col] != 0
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

# 7. Повертає числа, які можна поставити в клітинку за правилами
def allowed_numbers(board, row, col)
  (1..SIZE).select do |num|
    !in_row?(board, row, col, num) &&
      !in_col?(board, row, col, num) &&
      !in_block?(board, row, col, num)
  end
end

# 8. Один раз пробує заповнити все поле випадковими числами.
# Іде по клітинках зліва направо, зверху вниз і в кожну ставить
# випадкове число з тих, що підходять за правилами.
# Якщо для клітинки не лишилось жодного числа - повертає nil (глухий кут).
def try_fill_board
  board = Array.new(SIZE) { Array.new(SIZE, 0) }

  (0...SIZE).each do |r|
    (0...SIZE).each do |c|
      options = allowed_numbers(board, r, c)
      return nil if options.empty?

      board[r][c] = options.sample
    end
  end
  board
end

# 9. Генерує повністю заповнене правильне поле.
# Повторює спроби, доки одна не вдасться.
def generate_solution
  loop do
    board = try_fill_board
    return board if board
  end
end

# 10. Робить EMPTY_CELLS випадкових клітинок порожніми
def remove_cells(board)
  cells = []
  (0...SIZE).each do |r|
    (0...SIZE).each do |c|
      cells << [r, c]
    end
  end

  cells.shuffle.first(EMPTY_CELLS).each do |r, c|
    board[r][c] = 0
  end
end

# 11. Створює нове випадкове поле для гри
def generate_board
  board = generate_solution
  remove_cells(board)
  board
end

# 12. Перевіряє хід. Повертає текст помилки або nil, якщо хід правильний
def check_move(start_board, board, row, col, num)
  return "Цю клітинку змінювати не можна - це початкове число." if fixed_cell?(start_board, row, col)
  return nil if num == 0 # 0 - очистити клітинку
  return "Число #{num} вже є в рядку #{row + 1}." if in_row?(board, row, col, num)
  return "Число #{num} вже є в стовпці #{col + 1}." if in_col?(board, row, col, num)
  return "Число #{num} вже є в цьому блоці 2x2." if in_block?(board, row, col, num)

  nil
end

# 13. Перевіряє перемогу: усі клітинки заповнені і правила не порушені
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

# 14. Розбирає введений рядок "рядок стовпець число".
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

# 15. Виводить підказку з командами
def print_help
  puts "Команди:"
  puts "  рядок стовпець число  - зробити хід, наприклад: 1 2 3"
  puts "  рядок стовпець 0      - очистити клітинку"
  puts "  u                     - скасувати останній хід"
  puts "  h                     - показати цю довідку"
  puts "  q                     - завершити гру"
end

# 16. Виводить статистику
def print_stats(moves, errors)
  puts "Ходів: #{moves}, помилок: #{errors}"
end

# 17. Скасовує останній хід
def undo_move(board, history)
  if history.empty?
    puts "Немає ходів для скасування."
    return
  end

  row, col, old_value = history.pop
  board[row][col] = old_value
  puts "Останній хід скасовано."
end

# 18. Головний цикл гри
def play
  start_board = generate_board # нове випадкове поле
  board = copy_board(start_board)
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
    error = check_move(start_board, board, row, col, num)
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
