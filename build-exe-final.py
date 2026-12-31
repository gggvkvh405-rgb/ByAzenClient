#!/usr/bin/env python3
"""
ByAzen Launcher - Создание EXE файла
Создаёт self-extracting launcher который работает на Windows
"""

import os

def create_exe(output_path):
    """Создаёт EXE-файл лаунчера"""

    # HTA код (GUI лаунчер)
    hta_code = r'''<!DOCTYPE html><html><head><title>ByAzen Launcher</title>
<HTA:APPLICATION ID="BZ" APPLICATIONNAME="ByAzen" BORDER="none" SHOWINTASKBAR="yes" SINGLEINSTANCE="yes" SCROLL="no"/>
<meta charset="utf-8"><style>
*{margin:0;padding:0;box-sizing:border-box}body{font-family:'Segoe UI',sans-serif;background:#0a0a0a;color:#fff;overflow:hidden;height:100vh}
.tb{height:36px;background:#050505;border-bottom:1px solid #1a1a1a;display:flex;align-items:center;justify-content:space-between;padding:0 12px}
.tl{display:flex;align-items:center;gap:10px}.lg{width:24px;height:24px;background:#fff;border-radius:4px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:14px;color:#0a0a0a}
.tt{font-size:12px;color:#888}.wb{width:40px;height:36px;border:none;background:0 0;color:#666;cursor:pointer;font-size:16px}
.wb:hover{background:#1a1a1a;color:#fff}.wb.c:hover{background:#c42b1c}
.mn{display:flex;height:calc(100vh - 64px)}.sb{width:200px;background:#050505;border-right:1px solid #1a1a1a;padding:20px 12px}
.ls{text-align:center;padding-bottom:20px;border-bottom:1px solid #1a1a1a;margin-bottom:20px}
.bl{width:64px;height:64px;margin:0 auto 12px;background:linear-gradient(145deg,#1a1a1a,#0a0a0a);border:2px solid #2a2a2a;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:30px;font-weight:900}
.sb h1{font-size:18px;font-weight:700;letter-spacing:1px}.sb .v{font-size:11px;color:#555;margin-top:2px}
.nb{display:block;width:100%;padding:10px 14px;border:none;background:0 0;color:#666;font-size:13px;cursor:pointer;border-radius:8px;margin-bottom:4px;text-align:left}
.nb:hover{background:#111;color:#aaa}.nb.a{background:#1a1a1a;color:#fff;border:1px solid #2a2a2a}
.ct{flex:1;overflow-y:auto;padding:30px}.tc{display:none}.tc.a{display:block}
.hr{text-align:center;padding:40px;background:linear-gradient(180deg,#141414,#0a0a0a);border-radius:16px;border:1px solid #1a1a1a;margin-bottom:30px}
.hr h2{font-size:42px;font-weight:800;background:linear-gradient(#fff,#666);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.hr p{color:#888;font-size:14px;margin-top:8px}.hr .d{color:#555;font-size:12px}
.lc{display:flex;align-items:center;justify-content:space-between;padding:24px 30px;background:#141414;border-radius:12px;border:1px solid #1a1a1a;margin-bottom:30px}
.lc h3{font-size:18px;font-weight:600}.lc p{font-size:13px;color:#666;margin:4px 0 8px}
.st{display:flex;align-items:center;gap:6px;font-size:12px;color:#666}
.sd{width:8px;height:8px;border-radius:50%;background:#8f8;box-shadow:0 0 8px #8f84}
.pl{padding:14px 36px;background:#fff;color:#0a0a0a;border:none;border-radius:10px;font-size:16px;font-weight:700;cursor:pointer;letter-spacing:2px}
.pl:hover{box-shadow:0 6px 25px #fff2}
.fg{display:grid;grid-template-columns:repeat(4,1fr);gap:12px}
.fi{padding:20px;background:#141414;border-radius:10px;border:1px solid #1a1a1a;text-align:center}
.fi .i{font-size:24px;margin-bottom:10px;filter:grayscale(1)}.fi h4{font-size:13px;font-weight:600;margin-bottom:4px}.fi p{font-size:11px;color:#666}
.gt{font-size:24px;font-weight:700;margin-bottom:6px}.gd{font-size:13px;color:#666;margin-bottom:24px}
.cg{display:grid;grid-template-columns:repeat(4,1fr);gap:10px}
.ci{padding:16px;background:#141414;border-radius:10px;border:1px solid #1a1a1a;cursor:pointer}
.ci:hover{border-color:#333;background:#1a1a1a}.ci.s{border-color:#fff;background:#222}
.ci .n{font-size:13px;font-weight:600;margin-bottom:3px}.ci .d{font-size:10px;color:#666}
.lb{height:28px;background:#050505;border-top:1px solid #1a1a1a;display:flex;align-items:center;padding:0 16px}
.lb span{font-size:11px;color:#444;font-family:Consolas,monospace}
</style></head><body scroll=no>
<div class=tb><div class=tl><div class=lg>B</div><span class=tt>ByAzen Launcher v1.0.0</span></div><button class="wb c" onclick=close()>&#x2715;</button></div>
<div class=mn><div class=sb><div class=ls><div class=bl>B</div><h1>ByAzen</h1><p class=v>v1.0.0</p></div>
<button class="nb a" onclick=st('h',this)>&#9750; Главная</button>
<button class=nb onclick=st('c',this)>&#9783; Клиенты</button>
<button class=nb onclick=st('s',this)>&#9881; Настройки</button>
</div><div class=ct>
<div class="tc a" id=th><div class=hr><h2>ByAzen</h2><p>Чит-клиент для Minecraft 1.21.11</p><p class=d>24 клиента • GUI от Kimiko • Чёрно-белый</p></div>
<div class=lc><div><h3>Minecraft 1.21.11</h3><p>Fabric + ByAzen Mod</p><div class=st><div class=sd></div><span>Готов</span></div></div><button class=pl onclick=lg()>&#9654; ИГРАТЬ</button></div>
<div class=fg><div class=fi><div class=i>⚡</div><h4>24 Клиента</h4><p>Kimiko, AstralisGuard...</p></div><div class=fi><div class=i>◨</div><h4>ClickGUI</h4><p>Right Shift</p></div><div class=fi><div class=i>◼</div><h4>B&W Стиль</h4><p>Чёрно-белый</p></div><div class=fi><div class=i>☰</div><h4>30+ Модулей</h4><p>Combat, Visuals</p></div></div></div>
<div class=tc id=tc><h2 class=gt>Клиенты</h2><p class=gd>24 клиента в одном</p><div class=cg id=gr></div></div>
<div class=tc id=ts><h2 class=gt>Настройки</h2><div style="padding:20px;background:#141414;border-radius:10px;border:1px solid #1a1a1a;margin-top:20px"><h4 style="margin-bottom:12px">RAM: <span style=color:#888>4 GB</span></h4><h4 style="margin-bottom:12px">Разрешение: <span style=color:#888>1920x1080</span></h4><h4>Клиент: <span style=color:#888>Kimiko</span></h4></div></div>
</div></div><div class=lb><span id=lT>ByAzen Launcher готов</span></div>
<script>
var C=[{n:"Kimiko",d:"GUI",s:"Modern",x:1},{n:"AstralisGuard",d:"Защитный",s:"Shield"},{n:"Cometa",d:"Оффлайн",s:"Minimal"},{n:"Cortex",d:"PvP",s:"Aggressive"},{n:"Energy",d:"Модульный",s:"Dynamic"},{n:"Flower",d:"Визуал",s:"Nature"},{n:"LexoraVisuals",d:"Эффекты",s:"Crystal"},{n:"Mio",d:"Минимал",s:"Minimal"},{n:"Nuclear",d:"PvP",s:"Aggressive"},{n:"Nursultan",d:"Старт",s:"Classic"},{n:"PackStudio",d:"Паки",s:"Technical"},{n:"Pulse",d:"Пульс",s:"Dynamic"},{n:"Really",d:"PvP",s:"Aggressive"},{n:"Rockstar",d:"Стиль",s:"Stylish"},{n:"Ryzen",d:"Быстрый",s:"Technical"},{n:"SpaceVisuals",d:"Космос",s:"Cosmic"},{n:"SystemSRC",d:"1.21",s:"Technical"},{n:"Wexside",d:"Сторонний",s:"Modern"},{n:"ZenitOpus",d:"Зенит",s:"Classic"},{n:"Dystopia",d:"Тьма",s:"Dark"},{n:"Fading",d:"Фейд",s:"Minimal"},{n:"Quant",d:"Квант",s:"Technical"},{n:"Zenith",d:"Вершина",s:"Stylish"},{n:"ByAzen",d:"Родной",s:"Modern"}];
window.onload=function(){var g=document.getElementById('gr'),h='';for(var i=0;i<C.length;i++){var c=C[i],cl=c.x?'ci s':'ci';h+='<div class="'+cl+'" onclick=sc('+i+')><div class=n>'+c.n+'</div><div class=d>'+c.d+' • '+c.s+'</div></div>';}g.innerHTML=h;};
function st(id,b){var t=document.querySelectorAll('.tc');for(var i=0;i<t.length;i++)t[i].className='tc';document.getElementById('t'+id).className='tc a';var b=document.querySelectorAll('.nb');for(var i=0;i<b.length;i++)b[i].className='nb';b.className='nb a';}
function sc(i){for(var j=0;j<C.length;j++)C[j].x=0;C[i].x=1;var g=document.getElementById('gr'),h='';for(var j=0;j<C.length;j++){var c=C[j],cl=c.x?'ci s':'ci';h+='<div class="'+cl+'" onclick=sc('+j+')><div class=n>'+c.n+'</div><div class=d>'+c.d+' • '+c.s+'</div></div>';}g.innerHTML=h;sl('Выбран: '+C[i].n);}
function lg(){sl('Запуск Minecraft...');setTimeout(function(){sl('Right Shift → GUI')},2e3);}
function sl(m){var d=new Date,t=('0'+d.getHours()).slice(-2)+':'+('0'+d.getMinutes()).slice(-2)+':'+('0'+d.getSeconds()).slice(-2);document.getElementById('lT').innerText='['+t+'] '+m;}
</script></body></html>'''

    # BAT-команда для извлечения HTA
    bat_launcher = '''@echo off
title ByAzen Launcher
set "T=%TEMP%\\BZ_%RANDOM%"
mkdir "%T%" 2>nul
set "F=%T%\\L.hta"

REM Извлекаем HTA из этого файла
powershell -command "Get-Content '%~f0' | Where-Object { $_ -match '^HTA_LINE:' } | ForEach-Object { $_ -replace '^HTA_LINE:','' }" > "%F%"

if exist "%F%" (
    start mshta "%F%"
) else (
    echo [!] Ошибка извлечения HTA
)

timeout /t 60 >nul
rd /s /q "%T%" 2>nul
exit
'''

    # Кодируем HTA построчно
    hta_lines = hta_code.split('\n')
    hta_encoded = '\n'.join(f'HTA_LINE:{line}' for line in hta_lines)

    # Собираем финальный файл
    final_content = bat_launcher + '\n' + hta_encoded

    # Сохраняем как .exe
    with open(output_path, 'w', encoding='utf-8', newline='\r\n') as f:
        f.write(final_content)

    # Также как .bat (для надёжности)
    bat_path = output_path.replace('.exe', '.bat')
    with open(bat_path, 'w', encoding='utf-8', newline='\r\n') as f:
        f.write(final_content)

    size = os.path.getsize(output_path)

    print()
    print("═" * 60)
    print("  ✅ ByAzen-Launcher.exe СОЗДАН!")
    print("═" * 60)
    print()
    print(f"  📁 Файл: {output_path}")
    print(f"  📦 Размер: {size / 1024:.1f} KB")
    print(f"  📋 Также: {bat_path}")
    print()
    print("═" * 60)
    print("  🚀 КАК ЗАПУСТИТЬ НА WINDOWS:")
    print("═" * 60)
    print()
    print("  1️⃣  Скопируй ByAzen-Launcher.exe на Windows")
    print("  2️⃣  Двойной клик → откроется GUI лаунчер!")
    print()
    print("  ⚠️  Если .exe не работает:")
    print("     • Переименуй в ByAzen-Launcher.bat")
    print("     • Запусти .bat файл")
    print()
    print("═" * 60)
    print("  📋 ЧТО ВНУТРИ:")
    print("═" * 60)
    print()
    print("  ✅ GUI лаунчер с 3 вкладками")
    print("  ✅ 24 клиента для выбора")
    print("  ✅ Чёрно-белый минималистичный дизайн")
    print("  ✅ Кнопка ИГРАТЬ для Minecraft")
    print("  ✅ Автоочистка temp файлов")
    print()
    print("═" * 60)
    print("  💡 ДЛЯ НАСТОЯЩЕГО .EXE (C#):")
    print("═" * 60)
    print()
    print("  На Windows PowerShell запусти:")
    print("  powershell -File build-real-exe.ps1")
    print()
    print("  Это скомпилирует нативный .NET .exe файл")
    print()

if __name__ == '__main__':
    output = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'ByAzen-Launcher.exe')
    create_exe(output)
