require_relative 'errors'

module StudentGrades
  # Одна оцінка: студент, предмет, бал.
  # Поля лише для читання. Щоб змінити бал, створюємо новий запис (with_grade),
  # тому некоректний стан у записі з'явитися не може - усе перевіряється в initialize.
  class GradeRecord
    MIN_GRADE = 0
    MAX_GRADE = 100
    MAX_TEXT_LENGTH = 50

    # Ім'я: слова з літер (будь-якої абетки), між словами - один пробіл, дефіс або апостроф.
    # [[:alpha:]] - будь-яка літера, зокрема кирилиця: "Іван", "Anna-Maria", "Д'Артаньян"
    NAME_FORMAT = /\A[[:alpha:]]+([ '’ʼ-][[:alpha:]]+)*\z/

    # Предмет: те саме, але можна й цифри: "Math 2", "Web-3"
    # [[:alnum:]] - літера або цифра
    SUBJECT_FORMAT = /\A[[:alnum:]]+([ '’ʼ-][[:alnum:]]+)*\z/

    attr_reader :name, :subject, :grade

    def initialize(name:, subject:, grade:)
      @name = GradeRecord.check_name(name)
      @subject = GradeRecord.check_subject(subject)
      @grade = GradeRecord.check_grade(grade)
    end

    # Створює запис з рядка CSV. Усі поля CSV - рядки, тому оцінку перетворюємо в число
    def self.from_csv_row(row)
      GradeRecord.new(
        name: row['name'],
        subject: row['subject'],
        grade: GradeRecord.parse_grade(row['grade'])
      )
    end

    # Новий запис з тим самим студентом і предметом, але іншою оцінкою
    def with_grade(new_grade)
      GradeRecord.new(name: @name, subject: @subject, grade: new_grade)
    end

    # Масив для запису в CSV, у порядку колонок name,subject,grade
    def to_csv_row
      [@name, @subject, @grade]
    end

    # --- Перевірки полів ---
    # Кожна повертає коректне значення або викидає ValidationError.
    # Їх використовує і завантаження CSV, і меню під час введення.

    def self.check_name(value)
      check_text(value, NAME_FORMAT, "ім'я",
                 "лише літери; слова розділяються одним пробілом, дефісом або апострофом")
    end

    def self.check_subject(value)
      check_text(value, SUBJECT_FORMAT, 'предмет',
                 'літери та цифри; слова розділяються одним пробілом, дефісом або апострофом')
    end

    def self.check_grade(value)
      unless value.is_a?(Integer) && value.between?(MIN_GRADE, MAX_GRADE)
        raise ValidationError,
              "оцінка має бути цілим числом від #{MIN_GRADE} до #{MAX_GRADE} (отримано: #{value.inspect})"
      end

      value
    end

    # Текст з CSV або з клавіатури -> ціле число.
    # Integer(..., 10), а не to_i: "abc".to_i дає 0, "85.5".to_i дає 85,
    # а Integer в обох випадках викине ArgumentError
    def self.parse_grade(text)
      raise ValidationError, 'немає оцінки' if text.nil? || text.strip.empty?

      begin
        number = Integer(text, 10)
      rescue ArgumentError
        raise ValidationError, "оцінка має бути цілим числом (отримано: #{text.inspect})"
      end

      check_grade(number)
    end

    # Спільна перевірка для імені та предмета
    def self.check_text(value, format, field, rule)
      raise ValidationError, "немає поля «#{field}»" if value.nil?

      text = value.strip
      raise ValidationError, "поле «#{field}» порожнє" if text.empty?

      if text.length > MAX_TEXT_LENGTH
        raise ValidationError,
              "поле «#{field}» задовге: #{text.length} символів, максимум #{MAX_TEXT_LENGTH}"
      end

      unless format.match?(text)
        raise ValidationError, "некоректне поле «#{field}» #{text.inspect}: дозволено #{rule}"
      end

      text
    end
    private_class_method :check_text
  end
end
