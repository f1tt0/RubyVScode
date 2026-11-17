# frozen_string_literal: true

require 'json'

module Inventory
  class Error < StandardError; end
  class ReadError < Error; end
  class DataError < Error; end

  def self.load(path)
    raw = File.read(path, encoding: 'UTF-8')
  rescue Errno::ENOENT => e
    raise ReadError, "Не вдалося відкрити файл '#{path}': #{e.message}"
  else
    parse_and_validate(raw)
  end

  def self.total(products)
    products.reduce(0) do |sum, item|
      price = item['price_in_kopecks']
      qty   = item['quantity']
      sum + (price * qty)
    end
  end

  def self.parse_and_validate(raw)
    data = JSON.parse(raw)
  rescue JSON::ParserError => e
    raise DataError, "Синтаксична помилка JSON: #{e.message}"
  else
    unless data.is_a?(Array)
      raise DataError, 'Корінь JSON-документа має бути масивом'
    end

    validated = []
    data.each_with_index do |record, idx|
      num = idx + 1
      unless record.is_a?(Hash)
        raise DataError, "Запис ##{num}: елемент має бути об'єктом"
      end

      name = record['name']
      unless name.is_a?(String) && !name.strip.empty?
        raise DataError, "Запис ##{num}: поле 'name' має бути непорожнім рядком"
      end

      price = record['price_in_kopecks']
      unless price.is_a?(Integer) && price >= 0
        raise DataError, "Запис ##{num}: поле 'price_in_kopecks' має бути невід'ємним цілим числом"
      end

      quantity = record['quantity']
      unless quantity.is_a?(Integer) && quantity >= 0
        raise DataError, "Запис ##{num}: поле 'quantity' має бути невід'ємним цілим числом"
      end

      validated << {
        'name' => name,
        'price_in_kopecks' => price,
        'quantity' => quantity
      }
    end

    validated
  end
  private_class_method :parse_and_validate
end