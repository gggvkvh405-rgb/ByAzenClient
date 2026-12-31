# ByAzen Client

Универсальный чит-клиент для Minecraft 1.21.11 с GUI от Kimiko и 24 клиентами на выбор.

## 🎯 Описание

ByAzen - это Fabric-клиент для Minecraft 1.21.11, объединяющий лучшие функции из 24 различных чит-клиентов. GUI и HUD взяты от клиента Kimiko, переработаны в элегантном чёрно-белом стиле.

## ✨ Возможности

### 🎮 24 Клиента на выбор
- Kimiko, AstralisGuard, Cometa, Energy, Pulse, Nuclear, Ryzen, SpaceVisuals и другие
- Переключение через GUI в игре (Right Shift)
- Каждый клиент имеет свой стиль и особенности

### 🖥️ GUI от Kimiko
- **ClickGUI** - современное меню модулей
- **HUD** - ArrayList, Watermark, TargetHud, ArmorHud
- Чёрно-белая цветовая схема
- Анимации и плавные переходы

### 📦 30+ Модулей

**Display (Интерфейс)**
- Click GUI, ArrayList, Watermark, Armor HUD
- KeyStrokes, Target HUD, Cooldowns, Notifications
- Client Switcher, Info

**Visuals (Визуалы)**
- Crosshair, NameTags, Glow ESP, Block Overlay
- NoRender, ViewModel, HitColor, Trails
- Item Physics, Custom Hotbar

**Combat (Бой)**
- Kill Aura, Auto Clicker, Criticals, Velocity

**Movement (Движение)**
- Sprint, Flight, Speed, NoFall, Step

**Player (Игрок)**
- Auto Respawn, Chest Stealer, Anti AFK, Freecam, Scaffold

### 🎨 Стиль
- Чёрно-белая цветовая схема
- Минималистичный дизайн
- Плавные анимации
- Профессиональный вид

## 📥 Установка

### Требования
- Minecraft 1.21.11
- Fabric Loader 0.19.3+
- Fabric API
- Java 21+

### Сборка мода

```bash
cd ByAzen
./gradlew build
```

Готовый мод будет в `build/libs/byazen-client-1.0.0.jar`

### Установка в Minecraft

1. Скопируйте `byazen-client-1.0.0.jar` в папку `.minecraft/versions/1.21.11-fabric/mods/`
2. Запустите Minecraft с профилем Fabric 1.21.11
3. В игре нажмите **Right Shift** для открытия GUI

## 🚀 Лаунчер

Используйте ByAzen Launcher для удобного запуска:

```bash
cd Launcher
npm install
npm start
```

Подробнее в [Launcher/README.md](Launcher/README.md)

## 🎮 Использование

### В игре

- **Right Shift** - открыть/закрыть GUI
- **GUI** - переключение между модулями и клиентами
- **Слева** - панель выбора клиента (24 варианта)
- **Справа** - панели модулей по категориям

### Модули

1. Откройте GUI (Right Shift)
2. Выберите нужный клиент слева
3. Включите/выключите модули справа
4. Закройте GUI тем же Right Shift

## 📁 Структура проекта

```
ByAzenClient/
├── ByAzen/                    # Fabric мод
│   ├── src/main/java/com/byazen/
│   │   ├── client/           # Главный класс
│   │   ├── gui/              # GUI (от Kimiko)
│   │   ├── hud/              # HUD (от Kimiko)
│   │   ├── manager/          # Менеджер клиента
│   │   ├── module/           # Модули
│   │   │   ├── impl/         # Реализации модулей
│   │   │   └── settings/     # Настройки модулей
│   │   ├── mixin/            # Mixin-ы
│   │   └── utils/            # Утилиты
│   ├── build.gradle.kts
│   └── gradle.properties
│
├── Launcher/                  # Electron лаунчер
│   ├── src/
│   │   ├── main.js           # Главный процесс
│   │   ├── index.html        # UI
│   │   ├── styles.css        # Стили
│   │   └── renderer.js       # Рендер
│   ├── assets/
│   │   └── icon.png          # Иконка
│   └── package.json
│
└── [24 архива с исходниками клиентов]
```

## 🎨 Цветовая схема

```css
Фон:          #0A0A0A (почти чёрный)
Панели:       #141414 (тёмно-серый)
Текст:        #E8E8E8 (светло-серый)
Активный:     #FFFFFF (белый)
Границы:      #3A3A3A (серый)
```

## 📚 Технические детали

- **Язык**: Java 21
- **Framework**: Fabric
- **Minecraft**: 1.21.11
- **Сборка**: Gradle + Fabric Loom
- **GUI**: Кастомный (вдохновлён Kimiko)
- **Mixin**: SpongePowered Mixin
- **Лаунчер**: Electron 28

## 🔧 Разработка

### Сборка мода
```bash
cd ByAzen
./gradlew build
```

### Запуск в среде разработки
```bash
./gradlew runClient
```

### Генерация источников IDE
```bash
./gradlew genSources
```

## 📝 Лицензия

All Rights Reserved

## 🙏 Благодарности

- **Kimiko** - за GUI и HUD
- **Все 24 клиента** - за исходники и идеи
- **Fabric Team** - за отличный мод-лоадер

## ⚠️ Дисклеймер

Это образовательный проект. Используйте на свой страх и риск. Не используйте на серверах, где это запрещено правилами.

---

**ByAzen Client** - 24 клиента в одном • GUI от Kimiko • Чёрно-белый стиль
