#!/bin/bash
echo "========================================"
echo "   ByAzen Launcher - Сборка EXE"
echo "========================================"
echo ""

# Проверка Node.js
echo "[1/4] Проверка Node.js..."
if ! command -v node &> /dev/null; then
    echo "ОШИБКА: Node.js не найден!"
    echo "Установите Node.js с https://nodejs.org/"
    exit 1
fi

node --version
echo ""

# Переход в папку лаунчера
echo "[2/4] Переход в папку Launcher..."
cd Launcher

# Установка зависимостей
echo "[3/4] Установка зависимостей..."
npm install
if [ $? -ne 0 ]; then
    echo "ОШИБКА: Не удалось установить зависимости!"
    exit 1
fi
echo ""

# Сборка EXE
echo "[4/4] Сборка EXE файла..."
npx electron-builder --win --x64
if [ $? -ne 0 ]; then
    echo "ОШИБКА: Не удалось создать EXE!"
    exit 1
fi

echo ""
echo "========================================"
echo "   Сборка завершена успешно!"
echo "========================================"
echo ""
echo "EXE файл находится в: Launcher/dist/"
echo ""
