# ByAzen Launcher - Сборка EXE

## Быстрая сборка (Windows)

1. **Дважды кликните** на файл `build-exe.bat`
2. Дождитесь окончания сборки
3. EXE файл будет в папке `Launcher\dist\`

## Быстрая сборка (Linux/Mac)

```bash
chmod +x build-exe.sh
./build-exe.sh
```

## Ручная сборка

### Требования
- Node.js 18+ (скачать: https://nodejs.org/)
- Интернет для скачивания зависимостей

### Шаги

```bash
# 1. Перейти в папку лаунчера
cd Launcher

# 2. Установить зависимости
npm install

# 3. Запустить в режиме разработки (тест)
npm start

# 4. Собрать EXE для Windows
npx electron-builder --win --x64

# Или для всех платформ
npx electron-builder
```

## Результат

После сборки EXE файл будет в:
```
Launcher/dist/ByAzen Launcher Setup 1.0.0.exe
```

## Размер файла

Ожидаемый размер: ~80-120 MB (включает Electron runtime)

## Troubleshooting

### Ошибка: "Node.js не найден"
Установите Node.js с https://nodejs.org/

### Ошибка: "npm install" не работает
Проверьте интернет-соединение или попробуйте:
```bash
npm config set registry https://registry.npmjs.org/
npm install
```

### Ошибка при сборке EXE
Убедитесь что у вас достаточно места на диске (~500 MB для сборки)

---

**ByAzen Launcher** - Чёрно-белый стиль • 24 клиента • GUI от Kimiko
