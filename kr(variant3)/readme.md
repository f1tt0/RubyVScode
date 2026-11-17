# Контрольна робота з Ruby — Варіант 3

Модуль `Inventory`: завантаження та валідація `data/products.json`, підрахунок загальної вартості товарів у копійках.

## Структура

* `data/products.json` — вхідні дані про товари
* `lib/inventory.rb` — модуль `Inventory` (`load`, `total`) та класи помилок
* `main.rb` — скрипт запуску

## Запуск

```bash
ruby main.rb                   # читає data/products.json (виводить 262.50 грн)
ruby main.rb data/missing.json # перевірка помилки відсутнього файла
echo $LASTEXITCODE             # код завершення в PowerShell
```

Коди завершення: `0` — успіх, `2` — `Inventory::DataError`, `3` — `Inventory::ReadError`.

Потрібен лише Ruby >= 3.0 (використовується стандартна бібліотека `json`).