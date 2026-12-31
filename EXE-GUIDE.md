# ByAzen Launcher - Создание EXE

## 🎯 Готовые файлы для запуска

### 1. **ByAzen-Launcher.bat** (Портативный, работает сразу)
- ✅ Не требует установки
- ✅ Работает как EXE (можно переименовать в .exe)
- ✅ Чёрно-белый консольный интерфейс
- ✅ Запуск: просто двойной клик

### 2. **ByAzen.hta** (GUI лаунчер)
- ✅ HTML Application (работает как настоящее окно)
- ✅ Полноценный GUI с кнопками
- ✅ Чёрно-белый дизайн
- ✅ Запуск: двойной клик

### 3. **ByAzen-Launcher.exe** (Настоящий EXE)
Создаётся автоматически скриптом `build-real-exe.ps1`

## 🚀 Как создать EXE

### Метод 1: PowerShell (автоматический)
```powershell
# На Windows:
powershell -ExecutionPolicy Bypass -File build-real-exe.ps1
```

Создаст `ByAzen-Launcher.exe` через .NET компилятор.

### Метод 2: IExpress (встроен в Windows)
```cmd
build-exe-iexpress.bat
```

Создаст self-extracting EXE через встроенный IExpress.

### Метод 3: Electron (полнофункциональный)
```bash
cd Launcher
npm install
npx electron-builder --win
```

Создаст полнофункциональный Electron EXE (~100 MB).

## 📦 Структура файлов

```
ByAzenClient/
│
├── ByAzen-Launcher.bat          ← Портативный EXE (работает сразу)
├── build-real-exe.ps1           ← Создать настоящий .exe
├── build-exe-iexpress.bat       ← Создать через IExpress
├── build-exe.bat                ← Создать через Electron
│
├── Launcher/
│   ├── ByAzen.hta               ← GUI лаунчер (HTML Application)
│   ├── ByAzen-Launcher.bat      ← Консольный лаунчер
│   ├── src/
│   │   ├── main.js              ← Electron main process
│   │   ├── index.html           ← Electron UI
│   │   ├── styles.css           ← Стили
│   │   └── renderer.js          ← Electron renderer
│   ├── assets/
│   │   └── icon.png             ← Иконка
│   └── package.json             ← Electron зависимости
│
└── ByAzen/                      ← Fabric мод
    ├── src/                     ← Исходный код мода
    ├── build.gradle.kts
    └── gradle.properties
```

## 🎮 Использование

### Быстрый старт (без сборки)

1. **Консольный режим:**
   ```
   Двойной клик на ByAzen-Launcher.bat
   ```

2. **GUI режим:**
   ```
   Двойной клик на ByAzen.hta
   ```

3. **Полный EXE:**
   ```
   Запустить build-real-exe.ps1
   Запустить ByAzen-Launcher.exe
   ```

### В игре
- **Right Shift** → открыть GUI
- **Слева** → выбор клиента (24 варианта)
- **Справа** → модули по категориям

## 🎨 Особенности

### Консольный лаунчер (.bat)
- ✅ Работает без зависимостей
- ✅ Портативный
- ✅ Чёрно-белый ASCII дизайн
- ✅ Автоматическая установка мода

### GUI лаунчер (.hta)
- ✅ Полноценное окно
- ✅ 3 вкладки (Главная, Клиенты, Настройки)
- ✅ 24 карточки клиентов
- ✅ Чёрно-белый минимализм

### Electron лаунчер
- ✅ Кроссплатформенный
- ✅ Современные технологии
- ✅ Полная функциональность
- ✅ Размер: ~100 MB

## 🔧 Требования

### Для .bat/.hta (портативные):
- Windows 7+
- Ничего больше не нужно

### Для Electron:
- Node.js 18+
- Интернет для npm install

### Для сборки мода:
- Java 21+
- Gradle (включён в проект)

## 📊 Сравнение методов

| Метод | Размер | Сложность | Функционал |
|-------|--------|-----------|------------|
| .bat | ~10 KB | ⭐ Легко | Консоль |
| .hta | ~50 KB | ⭐ Легко | GUI окно |
| PS1→EXE | ~20 KB | ⭐⭐ Средне | GUI окно |
| Electron | ~100 MB | ⭐⭐⭐ Сложно | Полноценный |

## 💡 Рекомендации

**Для быстрого запуска:** используйте `ByAzen-Launcher.bat`

**Для красивого GUI:** используйте `ByAzen.hta`

**Для настоящего EXE:** запустите `build-real-exe.ps1`

**Для полной функциональности:** соберите через Electron

---

**ByAzen Launcher** - 3 способа запуска • Чёрно-белый стиль • 24 клиента
