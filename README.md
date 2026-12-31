# ByAzenClient

Архив исходников ByAzenClient (24 архива, ~8,3 ГБ).

## Что лежит в репозитории

Файлы меньше 95 МБ лежат целиком:

- `Cortex-sources.rar`
- `fading-src.zip`
- `SystemSRC 1.21.11.rar`
- `SystemSRC 26.2.rar`
- `Wexside-1.21.11-Main.rar`
- `zenith-source.rar`

Файлы больше 95 МБ разбиты на тома по 95 МБ (лимит GitHub — 100 МБ на файл):

```
AstralisGuard.rar.001 ... AstralisGuard.rar.010
CometaOffline.zip.001 ... CometaOffline.zip.007
dystopia-src.rar.001 ... dystopia-src.rar.002
Energy-1.21.11.zip.001 ... Energy-1.21.11.zip.006
FlowerSource.rar.001 ... FlowerSource.rar.002
KimikoSRC.zip.001 ... KimikoSRC.zip.005
LexoraVisuals-1.21.11-local.2-sources.zip.001 ... .002
mio-sources.rar.001 ... mio-sources.rar.003
Nuclear-1.21.11-src.rar.001 ... Nuclear-1.21.11-src.rar.002
Nursultan start.zip.001 ... Nursultan start.zip.009
PackStudio-Releases-main.zip.001 ... PackStudio-Releases-main.zip.003
pulse-1.21.11.zip.001 ... pulse-1.21.11.zip.009
really-1.21.11.rar.001 ... really-1.21.11.rar.006
RockstarOffline.zip.001 ... RockstarOffline.zip.008
RyzenClient-SRC.rar.001 ... RyzenClient-SRC.rar.007
SpaceVisuals-999-portable-final.zip.001 ... SpaceVisuals-999-portable-final.zip.011
src-quant.zip.001 ... src-quant.zip.002
ZenitOpus.zip.001 ... ZenitOpus.zip.004
```

## Как собрать обратно

Способ 1 — 7-Zip / WinRAR: открыть файл с расширением `.001` (или переименовать `.001` → `.rar`/`.zip` после склейки) и распаковать.

Способ 2 — вручную (cmd):

```bat
copy /b "AstralisGuard.rar.001"+"AstralisGuard.rar.002"+...+"AstralisGuard.rar.010" "AstralisGuard.rar"
```

Способ 3 — PowerShell-скрипт `join-parts.ps1` из этого репозитория: склеивает все тома в папку `joined` рядом со скриптом.

```powershell
powershell -ExecutionPolicy Bypass -File .\join-parts.ps1
```
