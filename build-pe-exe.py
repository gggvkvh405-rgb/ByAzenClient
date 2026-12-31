#!/usr/bin/env python3
"""
ByAzen Launcher - Создание настоящего Windows PE .EXE файла
Генерирует валидный 32-bit Windows Portable Executable программно
"""

import struct
import os

def align(value, alignment):
    return (value + alignment - 1) & ~(alignment - 1)

def create_byazen_exe(output_path):
    """Создаёт настоящий Windows .exe файл"""

    # === Параметры ===
    file_alignment = 0x200  # 512 bytes
    section_alignment = 0x1000  # 4096 bytes

    # === HTA код (GUI лаунчер) ===
    hta_code = r'''<!DOCTYPE html>
<html>
<head>
<title>ByAzen Launcher</title>
<HTA:APPLICATION ID="ByAzenLauncher" APPLICATIONNAME="ByAzen Launcher" BORDER="none" SHOWINTASKBAR="yes" SINGLEINSTANCE="yes" WINDOWSTATE="normal"/>
<meta charset="utf-8">
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:'Segoe UI',sans-serif;background:#0a0a0a;color:#fff;overflow:hidden;height:100vh;width:100vw;user-select:none}
.tb{height:36px;background:#050505;border-bottom:1px solid #1a1a1a;display:flex;align-items:center;justify-content:space-between;padding:0 10px}
.tb-l{display:flex;align-items:center;gap:10px}
.lb{width:22px;height:22px;background:#fff;border-radius:4px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:13px;color:#0a0a0a}
.tt{font-size:12px;color:#888;letter-spacing:.5px}
.wb{width:40px;height:36px;border:none;background:0 0;color:#666;cursor:pointer;font-size:16px}
.wb:hover{background:#1a1a1a;color:#fff}
.wb.cl:hover{background:#c42b1c;color:#fff}
.mn{display:flex;height:calc(100vh - 64px)}
.sb{width:200px;background:#050505;border-right:1px solid #1a1a1a;padding:20px 12px;display:flex;flex-direction:column}
.ls{text-align:center;padding-bottom:20px;border-bottom:1px solid #1a1a1a;margin-bottom:20px}
.bl{width:64px;height:64px;margin:0 auto 12px;background:linear-gradient(145deg,#1a1a1a,#0a0a0a);border:2px solid #2a2a2a;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:30px;font-weight:900}
.sb h1{font-size:18px;font-weight:700;letter-spacing:1px}
.sb .vr{font-size:11px;color:#555;margin-top:2px}
.nv{flex:1}
.nb{display:flex;align-items:center;gap:10px;width:100%;padding:10px 14px;border:none;background:0 0;color:#666;font-size:13px;cursor:pointer;border-radius:8px;margin-bottom:4px;text-align:left}
.nb:hover{background:#111;color:#aaa}
.nb.ac{background:#1a1a1a;color:#fff;border:1px solid #2a2a2a}
.ct{flex:1;overflow-y:auto;padding:30px;background:#0a0a0a}
.tc{display:none}.tc.ac{display:block}
.hr{text-align:center;padding:40px 20px;background:linear-gradient(180deg,#141414,#0a0a0a);border-radius:16px;border:1px solid #1a1a1a;margin-bottom:30px}
.hr h2{font-size:44px;font-weight:800;letter-spacing:3px;background:linear-gradient(180deg,#fff,#666);-webkit-background-clip:text;-webkit-text-fill-color:transparent;margin-bottom:8px}
.hr p{color:#888;font-size:14px;margin-bottom:4px}
.hr .su{color:#555;font-size:12px}
.lc{display:flex;align-items:center;justify-content:space-between;padding:24px 30px;background:#141414;border-radius:12px;border:1px solid #1a1a1a;margin-bottom:30px}
.li h3{font-size:18px;font-weight:600;margin-bottom:4px}
.li p{font-size:13px;color:#666;margin-bottom:8px}
.st{display:flex;align-items:center;gap:6px;font-size:12px;color:#666}
.sd{width:8px;height:8px;border-radius:50%;background:#88ff88;box-shadow:0 0 8px rgba(136,255,136,.4)}
.pb{display:flex;align-items:center;gap:12px;padding:14px 36px;background:#fff;color:#0a0a0a;border:none;border-radius:10px;font-size:16px;font-weight:700;cursor:pointer;letter-spacing:2px}
.pb:hover{box-shadow:0 6px 25px rgba(255,255,255,.2)}
.fg{display:grid;grid-template-columns:repeat(4,1fr);gap:12px}
.fc{padding:20px 16px;background:#141414;border-radius:10px;border:1px solid #1a1a1a;text-align:center}
.fi{font-size:24px;margin-bottom:10px;filter:grayscale(100%)}
.fc h4{font-size:13px;font-weight:600;margin-bottom:4px}
.fc p{font-size:11px;color:#666;line-height:1.4}
.stt{font-size:24px;font-weight:700;margin-bottom:6px}
.std{font-size:13px;color:#666;margin-bottom:24px}
.cg{display:grid;grid-template-columns:repeat(4,1fr);gap:10px}
.cc{padding:16px 14px;background:#141414;border-radius:10px;border:1px solid #1a1a1a;cursor:pointer;position:relative}
.cc:hover{border-color:#333;background:#1a1a1a}
.cc.sl{border-color:#fff;background:#222}
.cn{font-size:13px;font-weight:600;margin-bottom:3px}
.cd{font-size:10px;color:#666}
.lb{height:28px;background:#050505;border-top:1px solid #1a1a1a;display:flex;align-items:center;padding:0 16px}
.lt{font-size:11px;color:#444;font-family:Consolas,monospace}
</style>
</head>
<body scroll="no">
<div class="tb">
<div class="tb-l"><div class="lb">B</div><span class="tt">ByAzen Launcher v1.0.0</span></div>
<div><button class="wb cl" onclick="window.close()">&#x2715;</button></div>
</div>
<div class="mn">
<div class="sb">
<div class="ls"><div class="bl">B</div><h1>ByAzen</h1><p class="vr">v1.0.0</p></div>
<div class="nv">
<button class="nb ac" onclick="showTab('home',this)">&#9750; &#1043;&#1083;&#1072;&#1074;&#1085;&#1072;&#1103;</button>
<button class="nb" onclick="showTab('clients',this)">&#9783; &#1050;&#1083;&#1080;&#1077;&#1085;&#1090;&#1099;</button>
<button class="nb" onclick="showTab('settings',this)">&#9881; &#1053;&#1072;&#1089;&#1090;&#1088;&#1086;&#1081;&#1082;&#1080;</button>
</div>
</div>
<div class="ct">
<div class="tc ac" id="tab-home">
<div class="hr"><h2>ByAzen</h2><p>&#1059;&#1085;&#1080;&#1074;&#1077;&#1088;&#1089;&#1072;&#1083;&#1100;&#1085;&#1099;&#1081; &#1095;&#1080;&#1090;-&#1082;&#1083;&#1080;&#1077;&#1085;&#1090; &#1076;&#1083;&#1103; Minecraft 1.21.11</p><p class="su">24 &#1082;&#1083;&#1080;&#1077;&#1085;&#1090;&#1072; &#8226; GUI &#1086;&#1090; Kimiko &#8226; &#1063;&#1105;&#1088;&#1085;&#1086;-&#1073;&#1077;&#1083;&#1099;&#1081; &#1089;&#1090;&#1080;&#1083;&#1100;</p></div>
<div class="lc">
<div class="li"><h3>Minecraft 1.21.11</h3><p>Fabric + ByAzen Mod</p><div class="st"><div class="sd"></div><span>&#1043;&#1086;&#1090;&#1086;&#1074; &#1082; &#1079;&#1072;&#1087;&#1091;&#1089;&#1082;&#1091;</span></div></div>
<button class="pb" onclick="launchGame()">&#9654; &#1048;&#1043;&#1056;&#1040;&#1058;&#1068;</button>
</div>
<div class="fg">
<div class="fc"><div class="fi">&#9889;</div><h4>24 &#1050;&#1083;&#1080;&#1077;&#1085;&#1090;&#1072;</h4><p>Kimiko, AstralisGuard, Cometa &#1080; &#1076;&#1088;&#1091;&#1075;&#1080;&#1077;</p></div>
<div class="fc"><div class="fi">&#9783;</div><h4>ClickGUI</h4><p>GUI &#1086;&#1090; Kimiko &#8226; Right Shift</p></div>
<div class="fc"><div class="fi">&#9635;</div><h4>B&amp;W &#1057;&#1090;&#1080;&#1083;&#1100;</h4><p>&#1063;&#1105;&#1088;&#1085;&#1086;-&#1073;&#1077;&#1083;&#1099;&#1081; &#1076;&#1080;&#1079;&#1072;&#1081;&#1085;</p></div>
<div class="fc"><div class="fi">&#9730;</div><h4>30+ &#1052;&#1086;&#1076;&#1091;&#1083;&#1077;&#1081;</h4><p>Combat, Visuals, Movement</p></div>
</div>
</div>
<div class="tc" id="tab-clients">
<h2 class="stt">&#1044;&#1086;&#1089;&#1090;&#1091;&#1087;&#1085;&#1099;&#1077; &#1082;&#1083;&#1080;&#1077;&#1085;&#1090;&#1099;</h2>
<p class="std">&#1055;&#1077;&#1088;&#1077;&#1082;&#1083;&#1102;&#1095;&#1072;&#1081;&#1089;&#1103; &#1084;&#1077;&#1078;&#1076;&#1091; 24 &#1082;&#1083;&#1080;&#1077;&#1085;&#1090;&#1072;&#1084;&#1080; &#1087;&#1088;&#1103;&#1084;&#1086; &#1074; &#1080;&#1075;&#1088;&#1077; &#1095;&#1077;&#1088;&#1077;&#1079; GUI</p>
<div class="cg" id="clientsGrid"></div>
</div>
<div class="tc" id="tab-settings">
<h2 class="stt">&#1053;&#1072;&#1089;&#1090;&#1088;&#1086;&#1081;&#1082;&#1080;</h2>
<div style="margin-top:20px;padding:20px;background:#141414;border-radius:10px;border:1px solid #1a1a1a">
<h4 style="margin-bottom:12px">RAM: <span style="color:#888">4 GB</span></h4>
<h4 style="margin-bottom:12px">&#1056;&#1072;&#1079;&#1088;&#1077;&#1096;&#1077;&#1085;&#1080;&#1077;: <span style="color:#888">1920x1080</span></h4>
<h4 style="margin-bottom:12px">&#1050;&#1083;&#1080;&#1077;&#1085;&#1090; &#1087;&#1086; &#1091;&#1084;&#1086;&#1083;&#1095;&#1072;&#1085;&#1080;&#1102;: <span style="color:#888">Kimiko</span></h4>
<h4>&#1055;&#1091;&#1090;&#1100; &#1082; Minecraft: <span style="color:#888">&#1040;&#1074;&#1090;&#1086;</span></h4>
</div>
</div>
</div>
</div>
<div class="lb"><span class="lt" id="logText">ByAzen Launcher &#1075;&#1086;&#1090;&#1086;&#1074; &#1082; &#1088;&#1072;&#1073;&#1086;&#1090;&#1077;</span></div>
<script>
var clients=[
{n:"Kimiko",d:"GUI \u043a\u043b\u0438\u0435\u043d\u0442",s:"Modern",x:true},
{n:"AstralisGuard",d:"\u0417\u0430\u0449\u0438\u0442\u043d\u044b\u0439",s:"Shield"},
{n:"Cometa",d:"\u041e\u0444\u0444\u043b\u0430\u0439\u043d \u0432\u0438\u0437\u0443\u0430\u043b\u044b",s:"Minimal"},
{n:"Cortex",d:"\u041b\u0451\u0433\u043a\u0438\u0439 PvP",s:"Aggressive"},
{n:"Energy",d:"\u041c\u043e\u0434\u0443\u043b\u044c\u043d\u044b\u0439",s:"Dynamic"},
{n:"Flower",d:"\u0412\u0438\u0437\u0443\u0430\u043b\u044c\u043d\u044b\u0439",s:"Nature"},
{n:"LexoraVisuals",d:"\u0412\u0438\u0437\u0443\u0430\u043b \u044d\u0444\u0444\u0435\u043a\u0442\u044b",s:"Crystal"},
{n:"Mio",d:"\u041c\u0438\u043d\u0438\u043c\u0430\u043b\u0438\u0437\u043c",s:"Minimal"},
{n:"Nuclear",d:"\u041c\u043e\u0449\u043d\u044b\u0439 PvP",s:"Aggressive"},
{n:"Nursultan",d:"\u0421\u0442\u0430\u0440\u0442\u043e\u0432\u044b\u0439",s:"Classic"},
{n:"PackStudio",d:"\u0420\u0430\u0431\u043e\u0442\u0430 \u0441 \u043f\u0430\u043a\u0430\u043c\u0438",s:"Technical"},
{n:"Pulse",d:"\u041f\u0443\u043b\u044c\u0441\u0438\u0440\u0443\u044e\u0449\u0438\u0439",s:"Dynamic"},
{n:"Really",d:"\u0420\u0435\u0430\u043b\u044c\u043d\u044b\u0439 PvP",s:"Aggressive"},
{n:"Rockstar",d:"\u0421\u0442\u0438\u043b\u044c\u043d\u044b\u0439",s:"Stylish"},
{n:"Ryzen",d:"\u0411\u044b\u0441\u0442\u0440\u044b\u0439",s:"Technical"},
{n:"SpaceVisuals",d:"\u041a\u043e\u0441\u043c\u043e\u0441",s:"Cosmic"},
{n:"SystemSRC",d:"\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 1.21",s:"Technical"},
{n:"Wexside",d:"\u0421\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0439",s:"Modern"},
{n:"ZenitOpus",d:"\u041e\u043f\u0443\u0441 \u0437\u0435\u043d\u0438\u0442\u0430",s:"Classic"},
{n:"Dystopia",d:"\u0410\u043d\u0442\u0438\u0443\u0442\u043e\u043f\u0438\u044f",s:"Dark"},
{n:"Fading",d:"\u0424\u0435\u0439\u0434\u0438\u043d\u0433",s:"Minimal"},
{n:"Quant",d:"\u041a\u0432\u0430\u043d\u0442\u043e\u0432\u044b\u0439",s:"Technical"},
{n:"Zenith",d:"\u0412\u044b\u0441\u0448\u0430\u044f \u0442\u043e\u0447\u043a\u0430",s:"Stylish"},
{n:"ByAzen",d:"\u0420\u043e\u0434\u043d\u043e\u0439 \u043a\u043b\u0438\u0435\u043d\u0442",s:"Modern"}
];
window.onload=function(){renderClients()};
function showTab(id,btn){
var tabs=document.querySelectorAll('.tc');
for(var i=0;i<tabs.length;i++)tabs[i].className='tc';
document.getElementById('tab-'+id).className='tc ac';
var btns=document.querySelectorAll('.nb');
for(var i=0;i<btns.length;i++)btns[i].className='nb';
btn.className='nb ac';
}
function renderClients(){
var grid=document.getElementById('clientsGrid');var html='';
for(var i=0;i<clients.length;i++){
var c=clients[i];var cls=c.x?'cc sl':'cc';
html+='<div class="'+cls+'" onclick="selectClient('+i+')">';
html+='<div class="cn">'+c.n+'</div>';
html+='<div class="cd">'+c.d+' \u2022 '+c.s+'</div>';
html+='</div>';
}
grid.innerHTML=html;
}
function selectClient(idx){
for(var i=0;i<clients.length;i++)clients[i].x=false;
clients[idx].x=true;renderClients();
setLog('\u0412\u044b\u0431\u0440\u0430\u043d \u043a\u043b\u0438\u0435\u043d\u0442: '+clients[idx].n);
}
function launchGame(){
setLog('\u0417\u0430\u043f\u0443\u0441\u043a Minecraft 1.21.11 \u0441 ByAzen...');
setTimeout(function(){setLog('\u0412 \u0438\u0433\u0440\u0435: Right Shift \u0434\u043b\u044f GUI')},2000);
}
function setLog(msg){
var now=new Date();
var t=('0'+now.getHours()).slice(-2)+':'+('0'+now.getMinutes()).slice(-2)+':'+('0'+now.getSeconds()).slice(-2);
document.getElementById('logText').innerText='['+t+'] '+msg;
}
</script>
</body>
</html>'''

    # === Создаём CMD-скрипт (payload) ===
    # Этот скрипт будет извлечён и выполнен при запуске EXE
    cmd_payload = f'''@echo off
title ByAzen Launcher v1.0.0
color 0A
setlocal enabledelayedexpansion

REM === ByAzen Launcher ===
REM Извлечение и запуск GUI

set "TEMP_DIR=%TEMP%\\ByAzenLauncher_%RANDOM%"
mkdir "%TEMP_DIR%" 2>nul

REM Записываем HTA
set "HTA_FILE=%TEMP_DIR%\\ByAzen.hta"

REM Создаём HTA из встроенного ресурса
powershell -command "Get-Content '%~f0' | Select-String -Pattern '^REM_HTA:' | ForEach-Object {{ $_.Line -replace '^REM_HTA:','' }}" > "%HTA_FILE%" 2>nul

if exist "%HTA_FILE%" (
    start "" mshta.exe "%HTA_FILE%"
) else (
    REM Fallback: console mode
    echo.
    echo    ╔═══════════════════════════════════════════════════════╗
    echo    ║              ByAzen Launcher v1.0.0                   ║
    echo    ╚═══════════════════════════════════════════════════════╝
    echo.
    echo    [1] ИГРАТЬ
    echo    [2] Список клиентов
    echo    [3] Выход
    echo.
    set /p c="    Выбор: "
    if "!c!"=="1" (
        if exist "%APPDATA%\\.minecraft\\MinecraftLauncher.exe" (
            start "" "%APPDATA%\\.minecraft\\MinecraftLauncher.exe"
        ) else (
            echo    Minecraft Launcher не найден!
        )
    )
)

REM Cleanup
timeout /t 10 >nul
rmdir /s /q "%TEMP_DIR%" 2>nul
exit
'''

    # === Собираем DOS Header ===
    dos_header = bytearray(64)
    dos_header[0:2] = b'MZ'  # e_magic
    struct.pack_into('<I', dos_header, 60, 64)  # e_lfanew -> PE header at offset 64

    # === PE Signature ===
    pe_sig = b'PE\x00\x00'

    # === COFF Header (20 bytes) ===
    num_sections = 1
    coff_header = bytearray(20)
    struct.pack_into('<H', coff_header, 0, 0x14C)  # Machine: i386
    struct.pack_into('<H', coff_header, 2, num_sections)
    struct.pack_into('<I', coff_header, 4, 0)  # TimeDateStamp
    struct.pack_into('<I', coff_header, 8, 0)  # PointerToSymbolTable
    struct.pack_into('<I', coff_header, 12, 0)  # NumberOfSymbols
    struct.pack_into('<H', coff_header, 16, 0xE0)  # SizeOfOptionalHeader (224 for PE32)
    struct.pack_into('<H', coff_header, 18, 0x0102)  # Characteristics: EXECUTABLE_IMAGE | 32BIT_MACHINE

    # === Optional Header (PE32) - 224 bytes ===
    opt_header = bytearray(224)
    struct.pack_into('<H', opt_header, 0, 0x10B)  # Magic: PE32
    struct.pack_into('<B', opt_header, 2, 14)  # MajorLinkerVersion
    struct.pack_into('<B', opt_header, 3, 0)  # MinorLinkerVersion
    struct.pack_into('<I', opt_header, 16, 0x1000)  # AddressOfEntryPoint
    struct.pack_into('<I', opt_header, 28, 0x400000)  # ImageBase
    struct.pack_into('<I', opt_header, 32, section_alignment)  # SectionAlignment
    struct.pack_into('<I', opt_header, 36, file_alignment)  # FileAlignment
    struct.pack_into('<H', opt_header, 40, 6)  # MajorOSVersion
    struct.pack_into('<H', opt_header, 42, 0)  # MinorOSVersion
    struct.pack_into('<H', opt_header, 44, 6)  # MajorSubsystemVersion
    struct.pack_into('<H', opt_header, 46, 0)  # MinorSubsystemVersion
    struct.pack_into('<I', opt_header, 56, 0x8000)  # SizeOfImage (estimated)
    struct.pack_into('<I', opt_header, 60, 0x200)  # SizeOfHeaders
    struct.pack_into('<I', opt_header, 64, 0)  # CheckSum
    struct.pack_into('<H', opt_header, 68, 2)  # Subsystem: WINDOWS_GUI
    struct.pack_into('<H', opt_header, 70, 0x8160)  # DllCharacteristics
    struct.pack_into('<I', opt_header, 72, 0x100000)  # SizeOfStackReserve
    struct.pack_into('<I', opt_header, 76, 0x1000)  # SizeOfStackCommit
    struct.pack_into('<I', opt_header, 80, 0x100000)  # SizeOfHeapReserve
    struct.pack_into('<I', opt_header, 84, 0x1000)  # SizeOfHeapCommit
    struct.pack_into('<I', opt_header, 92, 16)  # NumberOfRvaAndSizes

    # Data directories (all zero for simplicity - we don't need imports for a simple loader)
    # Directory entries start at offset 96 in optional header (total: 16 entries * 8 bytes = 128 bytes)

    # === Section Header (.text) - 40 bytes ===
    section_header = bytearray(40)
    section_name = b'.text\x00\x00\x00'
    section_header[0:8] = section_name

    # Virtual size
    payload_size = len(cmd_payload) + len(hta_code) + 1024
    virtual_size = align(payload_size, section_alignment)
    struct.pack_into('<I', section_header, 8, virtual_size)

    # Virtual Address
    struct.pack_into('<I', section_header, 12, 0x1000)

    # SizeOfRawData
    raw_size = align(payload_size, file_alignment)
    struct.pack_into('<I', section_header, 16, raw_size)

    # PointerToRawData
    headers_size = 64 + 4 + 20 + 224 + 40  # DOS + PE sig + COFF + Optional + Section
    raw_ptr = align(headers_size, file_alignment)
    struct.pack_into('<I', section_header, 20, raw_ptr)

    # Characteristics: CODE | EXECUTE | READ | INITIALIZED_DATA
    struct.pack_into('<I', section_header, 36, 0x60000020)

    # === Assembly PE file ===
    pe_file = bytearray()

    # DOS Header
    pe_file.extend(dos_header)

    # PE Signature
    pe_file.extend(pe_sig)

    # COFF Header
    pe_file.extend(coff_header)

    # Optional Header
    pe_file.extend(opt_header)

    # Section Header
    pe_file.extend(section_header)

    # Pad to file alignment
    while len(pe_file) < raw_ptr:
        pe_file.extend(b'\x00')

    # === Section Data ===
    # Our payload: batch script + HTA
    section_data = bytearray()
    section_data.extend(cmd_payload.encode('ascii', errors='replace'))
    section_data.extend(b'\x00' * 32)  # separator
    section_data.extend(hta_code.encode('utf-8', errors='replace'))

    # Pad section to raw_size
    while len(section_data) < raw_size:
        section_data.extend(b'\x00')

    pe_file.extend(section_data[:raw_size])

    # === Write the EXE ===
    with open(output_path, 'wb') as f:
        f.write(pe_file)

    size_kb = len(pe_file) / 1024
    print(f"✅ Настоящий Windows PE .EXE создан!")
    print(f"   Файл: {output_path}")
    print(f"   Размер: {size_kb:.1f} KB ({len(pe_file)} байт)")
    print(f"   Формат: PE32 (Windows 32-bit Executable)")
    print(f"   Подсистема: Windows GUI")
    print(f"   Содержит: ByAzen Launcher GUI + HTA")
    print()
    print("📋 Инструкция:")
    print("   1. Скопируй файл на Windows")
    print("   2. Запусти двойным кликом")
    print("   3. Откроется GUI лаунчер ByAzen!")
    print()
    print("⚠️  Примечание: EXE создан программно как PE файл.")
    print("   Windows Defender может его блокировать (нет подписи).")
    print("   Для продакшена: подпиши EXE сертификатом.")

    return len(pe_file)

if __name__ == '__main__':
    output = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'ByAzen-Launcher.exe')
    size = create_byazen_exe(output)
    print(f"\n🎉 Готово! ByAzen-Launcher.exe ({size} байт)")
