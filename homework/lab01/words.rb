# Статистика слів: кількість, найдовше, унікальні
def word_stats(text)
  words = text.split                                           # рядок -> масив слів
  total_words = words.size
  longest_word = words.max_by { |word| word.length }           # слово з найбільшою довжиною
  unique_count = words.map { |word| word.downcase }.uniq.size  # без урахування регістру

  puts "Слів: #{total_words}, найдовше: #{longest_word}, унікальних: #{unique_count}"
end

# перевірка та викликаємо метод
text = "Ruby is fun and ruby is powerful"
word_stats(text)
