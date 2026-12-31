/**
 * ByAzen Launcher - Main Process (Electron)
 * Чёрно-белый минималистичный лаунчер для Minecraft с модом ByAzen.
 */
const { app, BrowserWindow, ipcMain, shell } = require('electron');
const path = require('path');
const { exec } = require('child_process');
const fs = require('fs');
const os = require('os');

let mainWindow;

function createWindow() {
    mainWindow = new BrowserWindow({
        width: 900,
        height: 600,
        minWidth: 800,
        minHeight: 550,
        frame: false, // Безрамочное окно для кастомного дизайна
        transparent: false,
        resizable: true,
        icon: path.join(__dirname, '..', 'assets', 'icon.png'),
        webPreferences: {
            nodeIntegration: true,
            contextIsolation: false,
            enableRemoteModule: true
        },
        backgroundColor: '#0a0a0a'
    });

    mainWindow.loadFile(path.join(__dirname, 'index.html'));

    // Убираем стандартное меню
    mainWindow.setMenuBarVisibility(false);

    mainWindow.on('closed', () => {
        mainWindow = null;
    });
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
    if (process.platform !== 'darwin') {
        app.quit();
    }
});

app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) {
        createWindow();
    }
});

// === IPC Handlers ===

// Закрытие окна
ipcMain.on('window-close', () => {
    app.quit();
});

// Свернуть окно
ipcMain.on('window-minimize', () => {
    if (mainWindow) mainWindow.minimize();
});

// Развернуть окно
ipcMain.on('window-maximize', () => {
    if (mainWindow) {
        if (mainWindow.isMaximized()) {
            mainWindow.unmaximize();
        } else {
            mainWindow.maximize();
        }
    }
});

// Запуск Minecraft с модом ByAzen
ipcMain.on('launch-minecraft', (event, options) => {
    const minecraftPath = findMinecraftPath();
    const modPath = path.join(__dirname, '..', '..', 'ByAzen', 'build', 'libs');

    if (!minecraftPath) {
        event.reply('launch-error', 'Minecraft не найден. Укажите путь в настройках.');
        return;
    }

    // Путь к Fabric mods directory
    const modsDir = path.join(minecraftPath, 'versions', '1.21.11-fabric', 'mods');

    // Проверяем существование директории
    if (!fs.existsSync(modsDir)) {
        fs.mkdirSync(modsDir, { recursive: true });
    }

    // Копируем мод в папку mods
    const byazenMod = findModJar(modPath);
    if (byazenMod) {
        const destPath = path.join(modsDir, path.basename(byazenMod));
        fs.copyFileSync(byazenMod, destPath);
        event.reply('launch-log', `Мод скопирован: ${destPath}`);
    }

    // Запускаем Minecraft
    const mcExecutable = getMinecraftExecutable(minecraftPath);
    if (mcExecutable) {
        const child = exec(`"${mcExecutable}"`, (error) => {
            if (error) {
                event.reply('launch-error', `Ошибка запуска: ${error.message}`);
            }
        });

        event.reply('launch-log', 'Minecraft запущен!');
        event.reply('launch-success');
    } else {
        event.reply('launch-error', 'Не удалось найти исполняемый файл Minecraft.');
    }
});

// Получить информацию о системе
ipcMain.on('get-system-info', (event) => {
    event.reply('system-info', {
        platform: os.platform(),
        arch: os.arch(),
        totalMem: Math.round(os.totalmem() / 1024 / 1024 / 1024) + ' GB',
        hostname: os.hostname(),
        javaVersion: getJavaVersion()
    });
});

// Открыть ссылку в браузере
ipcMain.on('open-link', (event, url) => {
    shell.openExternal(url);
});

// === Helper Functions ===

function findMinecraftPath() {
    const platform = os.platform();
    const home = os.homedir();

    const paths = {
        'win32': path.join(home, 'AppData', 'Roaming', '.minecraft'),
        'darwin': path.join(home, 'Library', 'Application Support', 'minecraft'),
        'linux': path.join(home, '.minecraft')
    };

    const mcPath = paths[platform];
    if (mcPath && fs.existsSync(mcPath)) {
        return mcPath;
    }
    return null;
}

function findModJar(dir) {
    if (!fs.existsSync(dir)) return null;
    const files = fs.readdirSync(dir);
    const jar = files.find(f => f.startsWith('byazen') && f.endsWith('.jar'));
    return jar ? path.join(dir, jar) : null;
}

function getMinecraftExecutable(mcPath) {
    const platform = os.platform();
    if (platform === 'win32') {
        const exePath = path.join(mcPath, 'MinecraftLauncher.exe');
        if (fs.existsSync(exePath)) return exePath;
    } else if (platform === 'darwin') {
        return '/Applications/Minecraft.app/Contents/MacOS/launcher';
    } else {
        // Linux - ищем в PATH
        return 'minecraft-launcher';
    }
    return null;
}

function getJavaVersion() {
    try {
        const { execSync } = require('child_process');
        const output = execSync('java -version 2>&1').toString();
        const match = output.match(/version "([^"]+)"/);
        return match ? match[1] : 'Не определена';
    } catch {
        return 'Не установлена';
    }
}
