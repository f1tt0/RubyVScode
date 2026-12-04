require_relative 'errors'

module SeaBattle
  # Перетворення координат з тексту ("B7") у числа (рядок, стовпець) і навпаки
  module Coordinates
    LETTERS = %w[A B C D E F G H I J]

    # "B7" -> [6, 1]. Якщо введення неправильне - викидає InvalidCoordinateError
    def self.parse(text)
      text = text.to_s.strip.upcase
      raise InvalidCoordinateError, "Ви нічого не ввели." if text.empty?

      letter = text[0]
      number = text[1..]

      col = LETTERS.index(letter)
      raise InvalidCoordinateError, "Стовпець має бути літерою від A до J." if col.nil?

      unless number.match?(/\A\d+\z/)
        raise InvalidCoordinateError, "Після літери має бути число від 1 до 10."
      end

      row = number.to_i - 1
      raise InvalidCoordinateError, "Рядок має бути від 1 до 10." if row < 0 || row > 9

      [row, col]
    end

    # [6, 1] -> "B7"
    def self.to_text(row, col)
      "#{LETTERS[col]}#{row + 1}"
    end
  end
end
