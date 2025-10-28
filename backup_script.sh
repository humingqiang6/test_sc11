#!/bin/bash

# Функция для создания резервной копии файла
create_backup() {
    local source_file="$1"
    
    if [ ! -f "$source_file" ]; then
        echo "Ошибка: файл $source_file не существует."
        exit 1
    fi
    
    # Генерируем случайное имя для резервной копии
    local backup_name="/workspace/backup_$(basename "$source_file")_$(date +%s)_$(openssl rand -hex 6)"
    
    # Создаем копию файла
    cp "$source_file" "$backup_name"
    
    echo "Резервная копия файла создана: $backup_name"
}

# Проверяем, передан ли аргумент
if [ $# -eq 0 ]; then
    echo "Использование: $0 <путь_к_файлу_для_резервного_копирования>"
    exit 1
fi

# Вызываем функцию резервного копирования
create_backup "$1"