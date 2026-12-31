@echo off
chcp 65001 >nul
title ByAzen Launcher
color 0F
mode con: cols=100 lines=35

echo.
echo    ╔══════════════════════════════════════════════════════════╗
echo    ║                                                          ║
echo    ║                  ██╗  ██╗██╗   ██╗                      ║
echo    ║                  ██║  ██║╚██╗ ██╔╝                      ║
echo    ║                  ███████║ ╚████╔╝                       ║
echo    ║                  ██╔══██║  ╚██╔╝                        ║
echo    ║                  ██║  ██║   ██║                         ║
echo    ║                  ╚═╝  ╚═╝   ╚═╝                         ║
echo    ║                                                          ║
echo    ║             Z E N    C L I E N T    v1.0.0               ║
echo    ║                                                          ║
echo    ╚══════════════════════════════════════════════════════════╝
echo.
echo    ┌──────────────────────────────────────────────────────────┐
echo    │  Minecraft 1.21.11 + Fabric + ByAzen Mod                 │
echo    │  24 clients • GUI from Kimiko • B^W Style                │
echo    └──────────────────────────────────────────────────────────┘
echo.
echo    [1] ИГРАТЬ - Запустить Minecraft с ByAzen
echo    [2] Клиенты - Список 24 доступных клиентов
echo    [3] Настройки - Конфигурация лаунчера
echo    [4] О программе
echo    [5] Выход
echo.
echo    ════════════════════════════════════════════════════════════
echo.

set /p choice="    Выбери действие [1-5]: "

if "%choice%"=="1" goto launch
if "%choice%"=="2" goto clients
if "%choice%"=="3" goto settings
if "%choice%"=="4" goto about
if "%choice%"=="5" goto exit
echo.
echo    [!] Неверный выбор. Попробуй снова.
timeout /t 2 >nul
cls
goto :eof

:launch
cls
echo.
echo    ╔══════════════════════════════════════════════════════════╗
echo    ║              ЛАВН ЗАПУСКА MINECRAFT                      ║
echo    ╚══════════════════════════════════════════════════════════╝
echo.
echo    Проверка системы...
echo.

REM Определяем путь к Minecraft
set MC_PATH=%APPDATA%\.minecraft
if "%OS%"=="Windows_NT" (
    if exist "%MC_PATH%" (
        echo    [+] Minecraft найден: %MC_PATH%
    ) else (
        echo    [-] Minecraft не найден в %MC_PATH%
        echo        Укажите путь вручную в настройках
    )
)

REM Проверяем Java
echo.
echo    Проверка Java...
java -version 2>nul
if %errorlevel% neq 0 (
    echo    [-] Java не найдена! Установите Java 21+
    echo        Скачать: https://adoptium.net/
) else (
    echo    [+] Java найдена
)

REM Проверяем мод
echo.
set MOD_PATH=%~dp0..\ByAzen\build\libs
if exist "%MOD_PATH%\byazen*.jar" (
    echo    [+] Мод ByAzen найден
    echo    [*] Копирование мода в папку mods...
    if not exist "%MC_PATH%\versions\1.21.11-fabric\mods" mkdir "%MC_PATH%\versions\1.21.11-fabric\mods"
    copy /y "%MOD_PATH%\byazen*.jar" "%MC_PATH%\versions\1.21.11-fabric\mods\" >nul 2>nul
    echo    [+] Мод установлен!
) else (
    echo    [-] Мод ByAzen не найден в %MOD_PATH%
    echo        Сначала соберите мод: cd ByAzen ^& gradlew build
)

echo.
echo    ──────────────────────────────────────────────────────────
echo.
echo    [*] Запуск Minecraft 1.21.11...
echo.
echo    В игре:
echo      • Right Shift - открыть GUI
echo      • Слева - выбор клиента из 24
echo      • Справа - модули по категориям
echo.

if exist "%MC_PATH%\MinecraftLauncher.exe" (
    echo    [*] Запуск через лаунчер Minecraft...
    start "" "%MC_PATH%\MinecraftLauncher.exe"
) else (
    echo    [!] Minecraft Launcher не найден
    echo        Запустите Minecraft вручную и выберите профиль Fabric 1.21.11
)

echo.
echo    Нажмите любую клавишу для возврата...
pause >nul
cls
goto :eof

:clients
cls
echo.
echo    ╔══════════════════════════════════════════════════════════╗
echo    ║            24 КЛИЕНТА В OДHOM                            ║
echo    ╚══════════════════════════════════════════════════════════╝
echo.
echo    ┌────┬────────────────────┬────────────────────────────────┐
echo    │ #  │ Клиент             │ Описание                       │
echo    ├────┼────────────────────┼────────────────────────────────┤
echo    │ 01 │ Kimiko             │ GUI клиент, Modern             │
echo    │ 02 │ AstralisGuard      │ Защитный, Shield               │
echo    │ 03 │ Cometa             │ Оффлайн визуалы, Minimal       │
echo    │ 04 │ Cortex             │ Лёгкий PvP, Aggressive         │
echo    │ 05 │ Energy             │ Модульный, Dynamic             │
echo    │ 06 │ Flower             │ Визуальный, Nature             │
echo    │ 07 │ LexoraVisuals      │ Визуал эффекты, Crystal        │
echo    │ 08 │ Mio                │ Минимализм, Minimal            │
echo    │ 09 │ Nuclear            │ Мощный PvP, Aggressive         │
echo    │ 10 │ Nursultan          │ Стартовый, Classic             │
echo    │ 11 │ PackStudio         │ Работа с паками, Technical     │
echo    │ 12 │ Pulse              │ Пульсирующий, Dynamic          │
echo    │ 13 │ Really             │ Реальный PvP, Aggressive       │
echo    │ 14 │ Rockstar           │ Стильный, Stylish              │
echo    │ 15 │ Ryzen              │ Быстрый, Technical             │
echo    │ 16 │ SpaceVisuals       │ Космос, Cosmic                 │
echo    │ 17 │ SystemSRC          │ Системный 1.21, Technical      │
echo    │ 18 │ Wexside            │ Сторонний, Modern              │
echo    │ 19 │ ZenitOpus          │ Опус зенита, Classic           │
echo    │ 20 │ Dystopia           │ Антиутопия, Dark               │
echo    │ 21 │ Fading             │ Фейдинг эффекты, Minimal       │
echo    │ 22 │ Quant              │ Квантовый, Technical           │
echo    │ 23 │ Zenith             │ Высшая точка, Stylish          │
echo    │ 24 │ ByAzen             │ Родной клиент, Modern          │
echo    └────┴────────────────────┴────────────────────────────────┘
echo.
echo    По умолчанию выбран: Kimiko
echo    Переключение в игре через GUI (Right Shift)
echo.
echo    Нажмите любую клавишу для возврата...
pause >nul
cls
goto :eof

:settings
cls
echo.
echo    ╔══════════════════════════════════════════════════════════╗
echo    ║                  НАСТРОЙКИ ЛАУНЧЕРА                      ║
echo    ╚══════════════════════════════════════════════════════════╝
echo.

REM Показываем текущие настройки
echo    Текущие настройки:
echo    ──────────────────────────────────────────────────────────
echo.
echo    Путь к Minecraft: %APPDATA%\.minecraft
echo.

java -version 2>&1 | findstr "version"
echo.

set RAM=4
set RES_W=1920
set RES_H=1080
set DEFAULT_CLIENT=Kimiko

echo    RAM: %RAM% GB
echo    Разрешение: %RES_W%x%RES_H%
echo    Клиент по умолчанию: %DEFAULT_CLIENT%
echo.
echo    ──────────────────────────────────────────────────────────
echo.
echo    [1] Изменить RAM
echo    [2] Изменить разрешение
echo    [3] Изменить путь к Minecraft
echo    [4] Назад
echo.

set /p setting="    Выбор [1-4]: "
if "%setting%"=="4" goto :eof

echo.
echo    Функция в разработке. Настройки сохраняются в config.json
echo.

echo    Нажмите любую клавишу для возврата...
pause >nul
cls
goto :eof

:about
cls
echo.
echo    ╔══════════════════════════════════════════════════════════╗
echo    ║                  О ПРОГРАММЕ                             ║
echo    ╚══════════════════════════════════════════════════════════╝
echo.
echo    ByAzen Launcher v1.0.0
echo.
echo    Универсальный чит-клиент для Minecraft 1.21.11
echo    с GUI от Kimiko и переключением между 24 клиентами.
echo.
echo    ──────────────────────────────────────────────────────────
echo.
echo    Особенности:
echo      • 24 клиента в одном моде
echo      • GUI и HUD от Kimiko (чёрно-белый стиль)
echo      • 30+ модулей (Combat, Visuals, Movement, Player)
echo      • ClickGUI по Right Shift
echo      • Панель выбора клиента слева
echo      • Панели модулей справа по категориям
echo.
echo    ──────────────────────────────────────────────────────────
echo.
echo    Minecraft: 1.21.11
echo    Loader: Fabric 0.19.5
echo    Java: 21+
echo.
echo    ByAzen Team (c) 2024
echo.
echo    Нажмите любую клавишу для возврата...
pause >nul
cls
goto :eof

:exit
echo.
echo    До встречи в Minecraft!
echo.
timeout /t 1 >nul
exit
