#!/bin/bash
# ~/.config/waybar/scripts/window-title.sh

# Получаем заголовок активного окна. Если окна нет, команда вернёт пустую строку.
TITLE=$(hyprctl activewindow -j | jq -r '.title')

# Если заголовок пуст, выводим текст-заглушку
if [ -z "$TITLE" ] || [ "$TITLE" = "null" ]; then
  echo "Desktop"
else
  # Если заголовок есть, выводим его, обрезая до 50 символов для примера
  echo "${TITLE:0:50}"
fi
