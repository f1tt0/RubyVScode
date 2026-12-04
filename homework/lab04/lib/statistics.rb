require 'json'

module SeaBattle
  # Статистика перемог і поразок.
  # Зберігається у файлі stats.json, тому не зникає після закриття програми.
  class Statistics
    FILE_PATH = File.join(__dir__, '..', 'stats.json')

    def initialize
      @wins = 0
      @losses = 0
      load_from_file
    end

    def add_win
      @wins += 1
      save_to_file
    end

    def add_loss
      @losses += 1
      save_to_file
    end

    def show
      puts
      puts "--- Статистика ---"
      puts "Перемог: #{@wins}"
      puts "Поразок: #{@losses}"
      puts "Усього ігор: #{@wins + @losses}"
    end

    private

    # Читає статистику з файлу. Якщо файлу немає або він пошкоджений - починаємо з нуля
    def load_from_file
      data = JSON.parse(File.read(FILE_PATH))

      unless data.is_a?(Hash) && valid_count?(data['wins']) && valid_count?(data['losses'])
        puts "У файлі статистики некоректні дані, статистику почато з нуля."
        return
      end

      @wins = data['wins']
      @losses = data['losses']
    rescue Errno::ENOENT
      # файлу ще немає - це перша гра, нічого не робимо
    rescue JSON::ParserError, SystemCallError
      puts "Не вдалося прочитати файл статистики, статистику почато з нуля."
    end

    def save_to_file
      data = { 'wins' => @wins, 'losses' => @losses }
      File.write(FILE_PATH, JSON.pretty_generate(data))
    rescue SystemCallError, IOError => e
      puts "Не вдалося зберегти статистику: #{e.message}"
    end

    # Кількість ігор - ціле невід'ємне число
    def valid_count?(value)
      value.is_a?(Integer) && value >= 0
    end
  end
end
