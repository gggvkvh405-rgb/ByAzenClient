/**
 * ByAzen Launcher - Renderer Process
 */

const { ipcRenderer } = require('electron');

// === Клиенты ===
const CLIENTS = [
    { name: 'Kimiko', desc: 'GUI клиент', style: 'Modern', selected: true },
    { name: 'AstralisGuard', desc: 'Защитный', style: 'Shield' },
    { name: 'Cometa', desc: 'Оффлайн визуалы', style: 'Minimal' },
    { name: 'Cortex', desc: 'Лёгкий PvP', style: 'Aggressive' },
    { name: 'Energy', desc: 'Модульный', style: 'Dynamic' },
    { name: 'Flower', desc: 'Визуальный', style: 'Nature' },
    { name: 'LexoraVisuals', desc: 'Визуал эффекты', style: 'Crystal' },
    { name: 'Mio', desc: 'Минимализм', style: 'Minimal' },
    { name: 'Nuclear', desc: 'Мощный PvP', style: 'Aggressive' },
    { name: 'Nursultan', desc: 'Стартовый', style: 'Classic' },
    { name: 'PackStudio', desc: 'Работа с паками', style: 'Technical' },
    { name: 'Pulse', desc: 'Пульсирующий', style: 'Dynamic' },
    { name: 'Really', desc: 'Реальный PvP', style: 'Aggressive' },
    { name: 'Rockstar', desc: 'Стильный', style: 'Stylish' },
    { name: 'Ryzen', desc: 'Быстрый', style: 'Technical' },
    { name: 'SpaceVisuals', desc: 'Космос', style: 'Cosmic' },
    { name: 'SystemSRC', desc: 'Системный 1.21', style: 'Technical' },
    { name: 'Wexside', desc: 'Сторонний', style: 'Modern' },
    { name: 'ZenitOpus', desc: 'Опус зенита', style: 'Classic' },
    { name: 'Dystopia', desc: 'Антиутопия', style: 'Dark' },
    { name: 'Fading', desc: 'Фейдинг эффекты', style: 'Minimal' },
    { name: 'Quant', desc: 'Квантовый', style: 'Technical' },
    { name: 'Zenith', desc: 'Высшая точка', style: 'Stylish' },
    { name: 'ByAzen', desc: 'Родной клиент', style: 'Modern' },
];

// === Инициализация ===
document.addEventListener('DOMContentLoaded', () => {
    initNavigation();
    initWindowControls();
    initLaunchButton();
    renderClientsGrid();
    requestSystemInfo();
});

// === Навигация ===
function initNavigation() {
    const navItems = document.querySelectorAll('.nav-item');
    navItems.forEach(item => {
        item.addEventListener('click', () => {
            // Убираем активный класс
            navItems.forEach(n => n.classList.remove('active'));
            document.querySelectorAll('.tab-content').forEach(t => t.classList.remove('active'));

            // Активируем выбранную вкладку
            item.classList.add('active');
            const tabId = 'tab-' + item.dataset.tab;
            document.getElementById(tabId).classList.add('active');
        });
    });
}

// === Управление окном ===
function initWindowControls() {
    document.getElementById('btn-close').addEventListener('click', () => {
        ipcRenderer.send('window-close');
    });

    document.getElementById('btn-minimize').addEventListener('click', () => {
        ipcRenderer.send('window-minimize');
    });

    document.getElementById('btn-maximize').addEventListener('click', () => {
        ipcRenderer.send('window-maximize');
    });
}

// === Кнопка запуска ===
function initLaunchButton() {
    const btn = document.getElementById('btn-launch');
    btn.addEventListener('click', () => {
        btn.classList.add('launching');
        btn.querySelector('.launch-btn-text').textContent = 'ЗАПУСК...';

        const statusDot = document.querySelector('.status-dot');
        const statusSpan = document.querySelector('.status-indicator span');

        statusDot.className = 'status-dot';
        statusDot.style.background = '#ffaa00';
        statusSpan.textContent = 'Запуск...';

        setLog('Запуск Minecraft 1.21.11 с ByAzen...');

        ipcRenderer.send('launch-minecraft', {
            ram: document.getElementById('ram-select').value,
            defaultClient: document.getElementById('default-client').value,
            width: parseInt(document.getElementById('res-width').value) || 1920,
            height: parseInt(document.getElementById('res-height').value) || 1080
        });
    });

    // Обработка ответов от main process
    ipcRenderer.on('launch-log', (event, message) => {
        setLog(message);
    });

    ipcRenderer.on('launch-error', (event, message) => {
        setLog('ОШИБКА: ' + message);
        const btn = document.getElementById('btn-launch');
        btn.classList.remove('launching');
        btn.querySelector('.launch-btn-text').textContent = 'ИГРАТЬ';

        const statusDot = document.querySelector('.status-dot');
        const statusSpan = document.querySelector('.status-indicator span');
        statusDot.style.background = '#ff6666';
        statusSpan.textContent = 'Ошибка';

        setTimeout(() => {
            statusDot.style.background = '';
            statusDot.className = 'status-dot ready';
            statusSpan.textContent = 'Готов к запуску';
        }, 3000);
    });

    ipcRenderer.on('launch-success', () => {
        setLog('Minecraft успешно запущен!');
        const btn = document.getElementById('btn-launch');
        btn.classList.remove('launching');
        btn.querySelector('.launch-btn-text').textContent = 'ИГРАТЬ';

        const statusDot = document.querySelector('.status-dot');
        const statusSpan = document.querySelector('.status-indicator span');
        statusDot.style.background = '';
        statusDot.className = 'status-dot ready';
        statusSpan.textContent = 'Запущен ✓';
    });

    ipcRenderer.on('system-info', (event, info) => {
        const sysInfo = document.getElementById('system-info');
        sysInfo.innerHTML = `
            <p>OS: ${info.platform} (${info.arch})</p>
            <p>RAM: ${info.totalMem}</p>
            <p>Java: ${info.javaVersion}</p>
        `;

        // Обновляем версию Java в настройках
        document.getElementById('java-version').textContent = info.javaVersion;
    });
}

// === Рендер клиентов ===
function renderClientsGrid() {
    const grid = document.getElementById('clients-grid');
    grid.innerHTML = '';

    CLIENTS.forEach((client, index) => {
        const card = document.createElement('div');
        card.className = 'client-card' + (client.selected ? ' selected' : '');
        card.innerHTML = `
            <div class="client-badge"></div>
            <div class="client-name">${client.name}</div>
            <div class="client-desc">${client.desc} • ${client.style}</div>
        `;

        card.addEventListener('click', () => {
            // Убираем selected у всех
            document.querySelectorAll('.client-card').forEach(c => c.classList.remove('selected'));
            CLIENTS.forEach(c => c.selected = false);

            // Выбираем текущий
            card.classList.add('selected');
            CLIENTS[index].selected = true;

            setLog(`Выбран клиент: ${client.name}`);
        });

        grid.appendChild(card);
    });
}

// === Системная информация ===
function requestSystemInfo() {
    ipcRenderer.send('get-system-info');
}

// === Лог ===
function setLog(message) {
    const logText = document.getElementById('log-text');
    const time = new Date().toLocaleTimeString('ru-RU', { hour: '2-digit', minute: '2-digit', second: '2-digit' });
    logText.textContent = `[${time}] ${message}`;
}
