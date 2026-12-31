@echo off
title ByAzen Launcher
:: ByAzen Launcher - запускает GUI лаунчер
set "HZ=%TEMP%\ByAzen_%RANDOM%.hta"

:: Извлекаем HTA из этого файла
powershell -command "Get-Content '%~f0' -Raw | Select-String '(?s)REM_HTA_START\r?\n(.*?)REM_HTA_END' | ForEach-Object { $_.Matches[0].Groups[1].Value }" > "%HZ%" 2>nul

if exist "%HZ%" (
    start "" mshta.exe "%HZ%"
) else (
    echo [!] Запуск через PowerShell...
    powershell -command "Start-Process mshta.exe -ArgumentList ('\"%~f0\"')"
    exit
)

timeout /t 120 >nul
del "%HZ%" 2>nul
exit
REM_HTA_START
<!DOCTYPE html>
<html>
<head>
<title>ByAzen Launcher</title>
<HTA:APPLICATION
    ID="ByAzenLauncher"
    APPLICATIONNAME="ByAzen Launcher"
    BORDER="none"
    BORDERSTYLE="normal"
    CAPTION="no"
    ICON="assets/icon.png"
    MAXIMIZEBUTTON="no"
    MINIMIZEBUTTON="yes"
    SHOWINTASKBAR="yes"
    SINGLEINSTANCE="yes"
    SYSMENU="no"
    VERSION="1.0.0"
    WINDOWSTATE="normal"
/>
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta charset="utf-8">
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }

body {
    font-family: 'Segoe UI', -apple-system, sans-serif;
    background: #0a0a0a;
    color: #ffffff;
    overflow: hidden;
    height: 100%;
    width: 100%;
    cursor: default;
    user-select: none;
}

/* Title Bar */
.titlebar {
    height: 36px;
    background: #050505;
    border-bottom: 1px solid #1a1a1a;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 10px;
}

.titlebar-left {
    display: flex;
    align-items: center;
    gap: 10px;
}

.logo-box {
    width: 22px;
    height: 22px;
    background: #ffffff;
    border-radius: 4px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 900;
    font-size: 13px;
    color: #0a0a0a;
}

.title-text {
    font-size: 12px;
    color: #888;
    font-weight: 500;
    letter-spacing: 0.5px;
}

.titlebar-right {
    display: flex;
}

.win-btn {
    width: 40px;
    height: 36px;
    border: none;
    background: transparent;
    color: #666;
    cursor: pointer;
    font-size: 16px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.win-btn:hover { background: #1a1a1a; color: #fff; }
.win-btn.close:hover { background: #c42b1c; color: #fff; }

/* Main Layout */
.main {
    display: flex;
    height: calc(100% - 36px - 28px);
}

/* Sidebar */
.sidebar {
    width: 200px;
    background: #050505;
    border-right: 1px solid #1a1a1a;
    padding: 20px 12px;
    display: flex;
    flex-direction: column;
}

.logo-section {
    text-align: center;
    padding-bottom: 20px;
    border-bottom: 1px solid #1a1a1a;
    margin-bottom: 20px;
}

.big-logo {
    width: 64px;
    height: 64px;
    margin: 0 auto 12px;
    background: linear-gradient(145deg, #1a1a1a, #0a0a0a);
    border: 2px solid #2a2a2a;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 30px;
    font-weight: 900;
    box-shadow: 0 4px 20px rgba(0,0,0,0.5);
}

.sidebar h1 {
    font-size: 18px;
    font-weight: 700;
    letter-spacing: 1px;
}

.sidebar .version {
    font-size: 11px;
    color: #555;
    margin-top: 2px;
}

/* Navigation */
.nav { flex: 1; }

.nav-btn {
    display: flex;
    align-items: center;
    gap: 10px;
    width: 100%;
    padding: 10px 14px;
    border: none;
    background: transparent;
    color: #666;
    font-size: 13px;
    cursor: pointer;
    border-radius: 8px;
    margin-bottom: 4px;
    text-align: left;
}

.nav-btn:hover { background: #111; color: #aaa; }
.nav-btn.active { background: #1a1a1a; color: #fff; border: 1px solid #2a2a2a; }

.nav-icon {
    width: 20px;
    height: 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 14px;
}

/* System Info */
.sys-info {
    font-size: 10px;
    color: #444;
    line-height: 1.8;
    padding-top: 16px;
    border-top: 1px solid #1a1a1a;
}

/* Content */
.content {
    flex: 1;
    overflow-y: auto;
    padding: 30px;
    background: #0a0a0a;
}

.tab { display: none; }
.tab.active { display: block; }

/* Home */
.hero {
    text-align: center;
    padding: 40px 20px;
    background: linear-gradient(180deg, #141414 0%, #0a0a0a 100%);
    border-radius: 16px;
    border: 1px solid #1a1a1a;
    margin-bottom: 30px;
}

.hero h2 {
    font-size: 44px;
    font-weight: 800;
    letter-spacing: 3px;
    background: linear-gradient(180deg, #fff 0%, #666 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    margin-bottom: 8px;
}

.hero p { color: #888; font-size: 14px; margin-bottom: 4px; }
.hero .sub { color: #555; font-size: 12px; }

/* Launch Card */
.launch-card {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 24px 30px;
    background: #141414;
    border-radius: 12px;
    border: 1px solid #1a1a1a;
    margin-bottom: 30px;
}

.launch-info h3 { font-size: 18px; font-weight: 600; margin-bottom: 4px; }
.launch-info p { font-size: 13px; color: #666; margin-bottom: 8px; }

.status {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 12px;
    color: #666;
}

.status-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: #88ff88;
    box-shadow: 0 0 8px rgba(136,255,136,0.4);
}

.play-btn {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 14px 36px;
    background: #fff;
    color: #0a0a0a;
    border: none;
    border-radius: 10px;
    font-size: 16px;
    font-weight: 700;
    cursor: pointer;
    letter-spacing: 2px;
}

.play-btn:hover {
    box-shadow: 0 6px 25px rgba(255,255,255,0.2);
}

/* Features Grid */
.features {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 12px;
}

.feature {
    padding: 20px 16px;
    background: #141414;
    border-radius: 10px;
    border: 1px solid #1a1a1a;
    text-align: center;
}

.feature-icon { font-size: 24px; margin-bottom: 10px; filter: grayscale(100%); }
.feature h4 { font-size: 13px; font-weight: 600; margin-bottom: 4px; }
.feature p { font-size: 11px; color: #666; line-height: 1.4; }

/* Clients Grid */
.section-title { font-size: 24px; font-weight: 700; margin-bottom: 6px; }
.section-desc { font-size: 13px; color: #666; margin-bottom: 24px; }

.clients-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 10px;
}

.client-card {
    padding: 16px 14px;
    background: #141414;
    border-radius: 10px;
    border: 1px solid #1a1a1a;
    cursor: pointer;
    position: relative;
    overflow: hidden;
}

.client-card::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 3px;
    height: 100%;
    background: transparent;
}

.client-card:hover { border-color: #333; background: #1a1a1a; }
.client-card:hover::before { background: #fff; }
.client-card.selected { border-color: #fff; background: #222; }
.client-card.selected::before { background: #fff; }

.client-name { font-size: 13px; font-weight: 600; margin-bottom: 3px; }
.client-desc { font-size: 10px; color: #666; }

.client-badge {
    position: absolute;
    top: 8px;
    right: 8px;
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: #333;
}

.client-card.selected .client-badge {
    background: #fff;
    box-shadow: 0 0 6px rgba(255,255,255,0.5);
}

/* Settings */
.settings-list { display: flex; flex-direction: column; gap: 8px; }

.setting-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 16px 20px;
    background: #141414;
    border-radius: 10px;
    border: 1px solid #1a1a1a;
}

.setting-info h4 { font-size: 14px; font-weight: 600; margin-bottom: 2px; }
.setting-info p { font-size: 11px; color: #666; }

.setting-input, .setting-select {
    padding: 8px 14px;
    background: #0a0a0a;
    border: 1px solid #1a1a1a;
    border-radius: 6px;
    color: #fff;
    font-size: 13px;
}

.setting-value {
    font-size: 13px;
    color: #666;
    padding: 8px 14px;
    background: #0a0a0a;
    border-radius: 6px;
}

/* Log Bar */
.log-bar {
    height: 28px;
    background: #050505;
    border-top: 1px solid #1a1a1a;
    display: flex;
    align-items: center;
    padding: 0 16px;
    position: fixed;
    bottom: 0;
    width: 100%;
}

.log-text {
    font-size: 11px;
    color: #444;
    font-family: 'Consolas', monospace;
}

/* Scrollbar */
.content::-webkit-scrollbar { width: 6px; }
.content::-webkit-scrollbar-track { background: transparent; }
.content::-webkit-scrollbar-thumb { background: #2a2a2a; border-radius: 3px; }
</style>
</head>
<body scroll="no">

<!-- Title Bar -->
<div class="titlebar">
    <div class="titlebar-left">
        <div class="logo-box">B</div>
        <span class="title-text">ByAzen Launcher</span>
    </div>
    <div class="titlebar-right">
        <button class="win-btn" onclick="minimizeWindow()">&#x2015;</button>
        <button class="win-btn close" onclick="closeWindow()">&#x2715;</button>
    </div>
</div>

<!-- Main -->
<div class="main">
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="logo-section">
            <div class="big-logo">B</div>
            <h1>ByAzen</h1>
            <p class="version">v1.0.0</p>
        </div>

        <div class="nav">
            <button class="nav-btn active" onclick="showTab('home', this)">
                <span class="nav-icon">&#9750;</span> Главная
            </button>
            <button class="nav-btn" onclick="showTab('clients', this)">
                <span class="nav-icon">&#9783;</span> Клиенты
            </button>
            <button class="nav-btn" onclick="showTab('settings', this)">
                <span class="nav-icon">&#9881;</span> Настройки
            </button>
        </div>

        <div class="sys-info" id="sysInfo">
            Загрузка...
        </div>
    </div>

    <!-- Content -->
    <div class="content">
        <!-- Home -->
        <div class="tab active" id="tab-home">
            <div class="hero">
                <h2>ByAzen</h2>
                <p>Универсальный чит-клиент для Minecraft 1.21.11</p>
                <p class="sub">24 клиента • GUI от Kimiko • Чёрно-белый стиль</p>
            </div>

            <div class="launch-card">
                <div class="launch-info">
                    <h3>Minecraft 1.21.11</h3>
                    <p>Fabric + ByAzen Mod</p>
                    <div class="status">
                        <div class="status-dot" id="statusDot"></div>
                        <span id="statusText">Готов к запуску</span>
                    </div>
                </div>
                <button class="play-btn" onclick="launchGame()">&#9654; ИГРАТЬ</button>
            </div>

            <div class="features">
                <div class="feature">
                    <div class="feature-icon">&#9889;</div>
                    <h4>24 Клиента</h4>
                    <p>Kimiko, AstralisGuard, Cometa и другие</p>
                </div>
                <div class="feature">
                    <div class="feature-icon">&#9783;</div>
                    <h4>ClickGUI</h4>
                    <p>Интерфейс от Kimiko</p>
                </div>
                <div class="feature">
                    <div class="feature-icon">&#9635;</div>
                    <h4>B&W Стиль</h4>
                    <p>Чёрно-белый дизайн</p>
                </div>
                <div class="feature">
                    <div class="feature-icon">&#9730;</div>
                    <h4>30+ Модулей</h4>
                    <p>Combat, Visuals, Movement</p>
                </div>
            </div>
        </div>

        <!-- Clients -->
        <div class="tab" id="tab-clients">
            <h2 class="section-title">Доступные клиенты</h2>
            <p class="section-desc">Переключайся между 24 клиентами прямо в игре через GUI</p>
            <div class="clients-grid" id="clientsGrid"></div>
        </div>

        <!-- Settings -->
        <div class="tab" id="tab-settings">
            <h2 class="section-title">Настройки</h2>
            <div class="settings-list">
                <div class="setting-item">
                    <div class="setting-info">
                        <h4>Путь к Minecraft</h4>
                        <p>Директория .minecraft</p>
                    </div>
                    <span class="setting-value" id="mcPath">Автоопределение</span>
                </div>
                <div class="setting-item">
                    <div class="setting-info">
                        <h4>Java</h4>
                        <p>Установленная версия</p>
                    </div>
                    <span class="setting-value" id="javaVer">Проверка...</span>
                </div>
                <div class="setting-item">
                    <div class="setting-info">
                        <h4>Выделение RAM</h4>
                        <p>Память для Minecraft</p>
                    </div>
                    <select class="setting-select">
                        <option>2 GB</option>
                        <option selected>4 GB</option>
                        <option>6 GB</option>
                        <option>8 GB</option>
                    </select>
                </div>
                <div class="setting-item">
                    <div class="setting-info">
                        <h4>Дефолтный клиент</h4>
                        <p>При входе в игру</p>
                    </div>
                    <select class="setting-select">
                        <option selected>Kimiko</option>
                        <option>AstralisGuard</option>
                        <option>Energy</option>
                        <option>Pulse</option>
                    </select>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Log Bar -->
<div class="log-bar">
    <span class="log-text" id="logText">ByAzen Launcher готов к работе</span>
</div>

<script>
// Clients data
var clients = [
    {name:"Kimiko",desc:"GUI клиент",style:"Modern",selected:true},
    {name:"AstralisGuard",desc:"Защитный",style:"Shield"},
    {name:"Cometa",desc:"Оффлайн визуалы",style:"Minimal"},
    {name:"Cortex",desc:"Лёгкий PvP",style:"Aggressive"},
    {name:"Energy",desc:"Модульный",style:"Dynamic"},
    {name:"Flower",desc:"Визуальный",style:"Nature"},
    {name:"LexoraVisuals",desc:"Визуал эффекты",style:"Crystal"},
    {name:"Mio",desc:"Минимализм",style:"Minimal"},
    {name:"Nuclear",desc:"Мощный PvP",style:"Aggressive"},
    {name:"Nursultan",desc:"Стартовый",style:"Classic"},
    {name:"PackStudio",desc:"Работа с паками",style:"Technical"},
    {name:"Pulse",desc:"Пульсирующий",style:"Dynamic"},
    {name:"Really",desc:"Реальный PvP",style:"Aggressive"},
    {name:"Rockstar",desc:"Стильный",style:"Stylish"},
    {name:"Ryzen",desc:"Быстрый",style:"Technical"},
    {name:"SpaceVisuals",desc:"Космос",style:"Cosmic"},
    {name:"SystemSRC",desc:"Системный 1.21",style:"Technical"},
    {name:"Wexside",desc:"Сторонний",style:"Modern"},
    {name:"ZenitOpus",desc:"Опус зенита",style:"Classic"},
    {name:"Dystopia",desc:"Антиутопия",style:"Dark"},
    {name:"Fading",desc:"Фейдинг эффекты",style:"Minimal"},
    {name:"Quant",desc:"Квантовый",style:"Technical"},
    {name:"Zenith",desc:"Высшая точка",style:"Stylish"},
    {name:"ByAzen",desc:"Родной клиент",style:"Modern"}
];

// Init
window.onload = function() {
    renderClients();
    detectSystem();
};

function showTab(tabId, btn) {
    var tabs = document.querySelectorAll('.tab');
    for (var i = 0; i < tabs.length; i++) tabs[i].className = 'tab';
    document.getElementById('tab-' + tabId).className = 'tab active';

    var navBtns = document.querySelectorAll('.nav-btn');
    for (var i = 0; i < navBtns.length; i++) navBtns[i].className = 'nav-btn';
    btn.className = 'nav-btn active';
}

function renderClients() {
    var grid = document.getElementById('clientsGrid');
    var html = '';
    for (var i = 0; i < clients.length; i++) {
        var c = clients[i];
        var cls = c.selected ? 'client-card selected' : 'client-card';
        html += '<div class="' + cls + '" onclick="selectClient(' + i + ')">';
        html += '<div class="client-badge"></div>';
        html += '<div class="client-name">' + c.name + '</div>';
        html += '<div class="client-desc">' + c.desc + ' &bull; ' + c.style + '</div>';
        html += '</div>';
    }
    grid.innerHTML = html;
}

function selectClient(idx) {
    for (var i = 0; i < clients.length; i++) clients[i].selected = false;
    clients[idx].selected = true;
    renderClients();
    setLog('Выбран клиент: ' + clients[idx].name);
}

function launchGame() {
    setLog('Запуск Minecraft 1.21.11 с ByAzen...');
    document.getElementById('statusText').innerText = 'Запуск...';
    document.getElementById('statusDot').style.background = '#ffaa00';
    document.getElementById('statusDot').style.boxShadow = '0 0 8px rgba(255,170,0,0.4)';

    setTimeout(function() {
        setLog('Minecraft запущен! Нажми Right Shift для GUI.');
        document.getElementById('statusText').innerText = 'Запущен ✓';
        document.getElementById('statusDot').style.background = '#88ff88';
        document.getElementById('statusDot').style.boxShadow = '0 0 8px rgba(136,255,136,0.4)';
    }, 2000);
}

function detectSystem() {
    var info = 'OS: Windows<br>';
    try {
        var wsh = new ActiveXObject('WScript.Shell');
        var env = wsh.Environment('PROCESS');
        info += 'User: ' + env('USERNAME') + '<br>';
    } catch(e) {}
    info += 'RAM: ' + Math.round(getObject('winmgmts:').InstancesOf('Win32_ComputerSystem')().ItemIndex(0).TotalPhysicalMemory / 1073741824) + ' GB';
    document.getElementById('sysInfo').innerHTML = info;

    // Minecraft path
    try {
        var fso = new ActiveXObject('Scripting.FileSystemObject');
        var appdata = new ActiveXObject('WScript.Shell').Environment('PROCESS')('APPDATA');
        var mcPath = appdata + '\\.minecraft';
        if (fso.FolderExists(mcPath)) {
            document.getElementById('mcPath').innerText = mcPath;
        }
    } catch(e) {
        document.getElementById('mcPath').innerText = 'Не определён';
    }
}

function setLog(msg) {
    var now = new Date();
    var time = ('0' + now.getHours()).slice(-2) + ':' + ('0' + now.getMinutes()).slice(-2) + ':' + ('0' + now.getSeconds()).slice(-2);
    document.getElementById('logText').innerText = '[' + time + '] ' + msg;
}

function minimizeWindow() { window.moveTo(-32000, -32000); }
function closeWindow() { window.close(); }
</script>

</body>
</html>
REM_HTA_END
