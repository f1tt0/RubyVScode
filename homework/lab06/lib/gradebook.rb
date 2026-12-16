require_relative 'grade_record'
require_relative 'grade_file'
require_relative 'errors'

module StudentGrades
  # Журнал оцінок: список записів, зміни зі збереженням у CSV і статистика.
  # Кожна зміна одразу записується у файл. Якщо записати не вдалося -
  # список у пам'яті залишається таким, як був.
  class Gradebook
    attr_reader :file_path

    def initialize(file_path, records)
      @file_path = file_path
      @records = records
    end

    def empty?
      @records.empty?
    end

    def count
      @records.size
    end

    # --- Студенти та предмети ---

    # Імена студентів за абеткою, без повторів.
    # uniq з блоком порівнює результат блоку: "Ivan" і "ivan" - один студент
    # (залишається написання, яке трапилось першим)
    def students
      @records.map { |record| record.name }.uniq { |name| name.downcase }.sort
    end

    def subjects
      @records.map { |record| record.subject }.uniq { |subject| subject.downcase }.sort
    end

    # Оцінки одного студента (ім'я без урахування регістру), за предметом
    def records_of(name)
      found = @records.select { |record| same_text?(record.name, name) }
      found.sort_by { |record| [record.subject, record.grade] }
    end

    # Пошук за частиною імені без урахування регістру: "iv" знайде "Ivan"
    def search(query)
      students.select { |name| name.downcase.include?(query.downcase) }
    end

    # --- Статистика ---

    # Середнє арифметичне оцінок (Float). Для порожнього списку - nil
    def average(records)
      return nil if records.empty?

      # to_f, бо 163 / 2 для цілих чисел дає 81, а потрібно 81.5
      records.map { |record| record.grade }.sum.to_f / records.size
    end

    # { "Ivan" => 81.5, "Maria" => 93.5, ... } за абеткою
    def student_averages
      result = {}
      students.each { |name| result[name] = average(records_of(name)) }
      result
    end

    # Усі оцінки з одного предмета (назва без урахування регістру)
    def records_for_subject(subject)
      @records.select { |record| same_text?(record.subject, subject) }
    end

    # { "Math" => 80.67, ... } за абеткою
    def subject_averages
      result = {}
      subjects.each { |subject| result[subject] = average(records_for_subject(subject)) }
      result
    end

    # Студенти з найвищим середнім балом. Якщо таких кілька - повертаємо всіх
    def best_students
      averages = student_averages
      return [] if averages.empty?

      best = averages.values.max
      averages.keys.select { |name| averages[name] == best }
    end

    def worst_students
      averages = student_averages
      return [] if averages.empty?

      worst = averages.values.min
      averages.keys.select { |name| averages[name] == worst }
    end

    # --- Зміни ---

    # Додає оцінку. Якщо студент або предмет уже є в журналі з іншим регістром
    # ("ivan" і "Ivan"), беремо наявне написання, щоб не з'явилось двох різних студентів.
    def add(name:, subject:, grade:)
      record = GradeRecord.new(
        name: existing_spelling(students, name),
        subject: existing_spelling(subjects, subject),
        grade: grade
      )

      save_changes(@records + [record])
      record
    end

    # Замінює оцінку в записі. Повертає новий запис
    def update(record, new_grade)
      new_record = record.with_grade(new_grade)

      # equal? - чи це той самий об'єкт, а не просто запис з такими самими значеннями.
      # Так змінюється саме обраний запис, навіть якщо у студента дві однакові оцінки
      new_records = @records.map do |item|
        item.equal?(record) ? new_record : item
      end

      save_changes(new_records)
      new_record
    end

    def delete(record)
      save_changes(@records.select { |item| !item.equal?(record) })
      record
    end

    private

    # Спершу записуємо файл, і лише після успіху замінюємо список у пам'яті.
    # Якщо GradeFile викине FileError - @records залишиться старим.
    # (Старий масив не змінюємо: +, map і select створюють нові масиви.)
    def save_changes(new_records)
      GradeFile.write(@file_path, new_records)
      @records = new_records
    end

    def same_text?(first, second)
      first.downcase == second.strip.downcase
    end

    def existing_spelling(list, value)
      found = list.find { |item| same_text?(item, value) }
      found || value
    end
  end
end
