require_relative 'errors'

module StudentGrades
  # Текст звіту. Кожна секція - окремий метод, що повертає масив рядків.
  # Меню показує ці секції в консолі, а build збирає з них увесь звіт для report.txt.
  module Report
    NO_DATA = '  Даних немає: у журналі ще немає жодної оцінки.'.freeze

    def self.build(gradebook)
      lines = []
      lines << 'ЗВІТ ПРО УСПІШНІСТЬ СТУДЕНТІВ'
      lines << "Сформовано: #{Time.now.strftime('%d.%m.%Y %H:%M')}"
      lines << "Файл даних: #{gradebook.file_path}"
      lines << "Оцінок: #{gradebook.count}, студентів: #{gradebook.students.size}, " \
               "предметів: #{gradebook.subjects.size}"
      lines << ''
      lines << '1. Оцінки студентів'
      lines += students_section(gradebook, gradebook.students)
      lines << ''
      lines << '2. Середній бал студентів'
      lines += averages_section(gradebook)
      lines << ''
      lines << '3. Найвищий і найнижчий середній бал'
      lines += best_worst_section(gradebook)
      lines << ''
      lines << '4. Середній бал за предметами'
      lines += subjects_section(gradebook)
      lines.join("\n") + "\n"
    end

    # Записує звіт у файл (File.write перезаписує старий звіт - це нам і треба)
    def self.save(path, text)
      File.write(path, text)
    rescue SystemCallError, IOError => e
      raise FileError, "не вдалося зберегти звіт у '#{path}': #{e.message}"
    end

    # Оцінки переданих студентів, згруповані за студентом
    def self.students_section(gradebook, names)
      return [NO_DATA] if names.empty?

      lines = []
      names.each do |name|
        records = gradebook.records_of(name)
        lines << "  #{name} (середній бал #{number(gradebook.average(records))})"

        width = column_width(records.map { |record| record.subject })
        records.each do |record|
          lines << "    #{record.subject.ljust(width)} #{record.grade.to_s.rjust(3)}"
        end
      end
      lines
    end

    def self.averages_section(gradebook)
      averages = gradebook.student_averages
      return [NO_DATA] if averages.empty?

      width = column_width(averages.keys)
      averages.map do |name, value|
        count = gradebook.records_of(name).size
        "  #{name.ljust(width)} #{number(value).rjust(6)}  (оцінок: #{count})"
      end
    end

    def self.best_worst_section(gradebook)
      return [NO_DATA] if gradebook.empty?

      averages = gradebook.student_averages
      best = gradebook.best_students
      worst = gradebook.worst_students
      [
        "  Найвищий:  #{best.join(', ')} (#{number(averages[best.first])})",
        "  Найнижчий: #{worst.join(', ')} (#{number(averages[worst.first])})"
      ]
    end

    def self.subjects_section(gradebook)
      averages = gradebook.subject_averages
      return [NO_DATA] if averages.empty?

      width = column_width(averages.keys)
      averages.map do |subject, value|
        count = gradebook.records_for_subject(subject).size
        "  #{subject.ljust(width)} #{number(value).rjust(6)}  (оцінок: #{count})"
      end
    end

    # 81.5 -> "81.50": завжди дві цифри після крапки
    def self.number(value)
      format('%.2f', value)
    end

    # Ширина колонки = найдовший текст, але не менше 10 символів
    def self.column_width(texts)
      (texts.map { |text| text.length } + [10]).max
    end

    private_class_method :number, :column_width
  end
end
