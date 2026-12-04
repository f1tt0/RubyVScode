# Власні класи помилок гри
module SeaBattle
  # Базова помилка гри, від неї наслідуються всі інші
  class GameError < StandardError; end

  # Некоректні координати (наприклад, "Z5" або "A11")
  class InvalidCoordinateError < GameError; end

  # Постріл у клітинку, куди вже стріляли
  class AlreadyShotError < GameError; end
end
