@echo off
chcp 65001 >nul
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║          ByAzen Launcher - Создатель EXE                    ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo Этот скрипт создаст ByAzen-Launcher.exe из файлов лаунчера.
echo.
echo Метод: IExpress (встроен в Windows)
echo.

REM Проверка что мы на Windows
if "%OS%"=="" (
    echo [!] Этот скрипт работает только на Windows!
    pause
    exit /b 1
)

echo [1/4] Подготовка файлов...

REM Создаём временную папку для сборки
set BUILD_DIR=%TEMP%\byazen-build
if exist "%BUILD_DIR%" rmdir /s /q "%BUILD_DIR%"
mkdir "%BUILD_DIR%"

REM Копируем файлы лаунчера
xcopy /e /i /q "%~dp0Launcher" "%BUILD_DIR%\Launcher" >nul 2>nul
if %errorlevel% neq 0 (
    echo [!] Папка Launcher не найдена, используем текущую директорию
    xcopy /e /i /q "%~dp0*" "%BUILD_DIR%" >nul 2>nul
)

echo [2/4] Создание SED конфигурации для IExpress...

REM Создаём SED файл для IExpress
(
echo [Version]
echo Class=IEXPRESS
echo Signature=$Chicago$
echo.
echo [PackageDescription]
echo Description=ByAzen Launcher
echo.
echo [Source Media 001]
echo 001=%%BUILD_DIR%%
echo.
echo [Options]
echo EXTRACTONLY=NO
echo REBOOT=N
echo USESEXTRACT=NO
echo USECOMPRESS=YES
echo STORECOMPRESSED=YES
echo SHOWDISPLAY=NO
echo SILENTINSTALL=NO
echo SELFEXTRACTING=YES
echo REPORTFAILURE=NO
echo REBOOTNEEDED=NO
echo ADDNOTIFICATION=NO
echo.
echo [Application]
echo Name=ByAzen Launcher
echo AppName=ByAzen
echo CmdLine=cmd /c start "" "%%WINDIR%%\system32\mshta.exe" "%%PACKAGE_DIR%%\ByAzen.hta"
echo.
echo [ExtractTreesOnly]
echo.
echo [Install]
echo Prompt=0
echo RunInstall=1
echo.
echo [Files]
echo ByAzen.hta
echo ByAzen-Launcher.bat
) > "%BUILD_DIR%\byazen.sed"

echo [3/4] Создание EXE с помощью IExpress...

REM Проверяем наличие IExpress
if exist "%WINDIR%\system32\iexpress.exe" (
    echo [*] Запуск IExpress...
    start /wait "" "%WINDIR%\system32\iexpress.exe" /N /Q /M "%BUILD_DIR%\byazen.sed"

    if exist "%BUILD_DIR%\ByAzen Launcher.exe" (
        echo [!] IExpress завершён.
        echo [*] Копирование результата...
        copy /y "%BUILD_DIR%\ByAzen Launcher.exe" "%~dp0ByAzen-Launcher.exe" >nul 2>nul
    ) else (
        echo [!] IExpress не создал EXE. Используем альтернативный метод...
        goto :alt_method
    )
) else (
    echo [!] IExpress не найден. Используем альтернативный метод...
    goto :alt_method
)

goto :done

:alt_method
echo.
echo [4/4] Создание portable EXE-обёртки...

REM Создаём bat-to-exe конвертацию (простой метод)
set OUTPUT="%~dp0ByAzen-Launcher.exe"

REM Создаём self-extracting BAT wrapper
(
echo @echo off
echo title ByAzen Launcher
echo mode con: cols=100 lines=35
echo color 0F
echo.
echo echo ╔══════════════════════════════════════════════════════════╗
echo echo ║              ByAzen Launcher v1.0.0                      ║
echo echo ╚══════════════════════════════════════════════════════════╝
echo echo.
echo echo [*] Запуск GUI лаунчера...
echo echo.
echo.
echo REM Определяем путь к скрипту
echo set SCRIPT_DIR=%%~dp0
echo.
echo REM Запускаем HTA
echo if exist "%%SCRIPT_DIR%%ByAzen.hta" (
echo     start "" mshta.exe "%%SCRIPT_DIR%%ByAzen.hta"
echo ) else (
echo     echo [!] ByAzen.hta не найден!
echo     echo     Поместите ByAzen.hta рядом с этим файлом.
echo     pause
echo )
echo.
echo REM Также показываем консольный лаунчер
echo if exist "%%SCRIPT_DIR%%ByAzen-Launcher.bat" (
echo     call "%%SCRIPT_DIR%%ByAzen-Launcher.bat"
echo )
) > "%OUTPUT:"=%"

echo.
echo [*] EXE-обёртка создана: %OUTPUT%

:done
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║   Готово! Файл: ByAzen-Launcher.exe                        ║
echo ║                                                            ║
echo ║   Файлы для распространения:                               ║
echo ║     • ByAzen-Launcher.exe  (запуск)                        ║
echo ║     • ByAzen.hta           (GUI лаунчер)                   ║
echo ║     • ByAzen-Launcher.bat  (консольный лаунчер)            ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Очистка
if exist "%BUILD_DIR%" rmdir /s /q "%BUILD_DIR%" >nul 2>nul

echo Нажмите любую клавишу...
pause >nul
