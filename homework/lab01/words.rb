def word_stats(text)
  words = text.split
  total_words = words.size
  longest_word = words.max_by { |word| word.length }
  unique_count = words.map { |word| word.downcase }.uniq.size

  puts "Слів: #{total_words}, найдовше: #{longest_word}, унікальних: #{unique_count}"
end

# перевірка та викликаємо метод
text = "Ruby is fun and ruby is powerful"
word_stats(text)