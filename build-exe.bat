@echo off
chcp 65001 >nul
echo ========================================
echo    ByAzen Launcher - Сборка EXE
echo ========================================
echo.

REM Проверка Node.js
echo [1/4] Проверка Node.js...
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ОШИБКА: Node.js не найден!
    echo Установите Node.js с https://nodejs.org/
    pause
    exit /b 1
)

node --version
echo.

REM Переход в папку лаунчера
echo [2/4] Переход в папку Launcher...
cd Launcher

REM Установка зависимостей
echo [3/4] Установка зависимостей...
call npm install
if %errorlevel% neq 0 (
    echo ОШИБКА: Не удалось установить зависимости!
    pause
    exit /b 1
)
echo.

REM Сборка EXE
echo [4/4] Сборка EXE файла...
call npx electron-builder --win --x64
if %errorlevel% neq 0 (
    echo ОШИБКА: Не удалось создать EXE!
    pause
    exit /b 1
)

echo.
echo ========================================
echo    Сборка завершена успешно!
echo ========================================
echo.
echo EXE файл находится в: Launcher\dist\
echo.
pause
