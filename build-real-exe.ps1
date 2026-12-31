# ByAzen Launcher - Создатель настоящего EXE
# Запуск: PowerShell -ExecutionPolicy Bypass -File build-real-exe.ps1

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor White
Write-Host "║                                                            ║" -ForegroundColor White
Write-Host "║          ByAzen Launcher - Создание EXE                     ║" -ForegroundColor White
Write-Host "║                                                            ║" -ForegroundColor White
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor White
Write-Host ""

# C# код для EXE лаунчера
$csharpCode = @'
using System;
using System.Diagnostics;
using System.Drawing;
using System.Windows.Forms;
using System.IO;
using System.Runtime.InteropServices;

namespace ByAzenLauncher
{
    public class LauncherForm : Form
    {
        // Colors - B&W theme
        private Color bgColor = Color.FromArgb(10, 10, 10);
        private Color panelColor = Color.FromArgb(20, 20, 20);
        private Color borderColor = Color.FromArgb(42, 42, 42);
        private Color textColor = Color.FromArgb(232, 232, 232);
        private Color dimColor = Color.FromArgb(100, 100, 100);
        private Color white = Color.White;

        private Panel sidebar;
        private Panel contentArea;
        private Label statusLabel;

        public LauncherForm()
        {
            this.Text = "ByAzen Launcher v1.0.0";
            this.Size = new Size(900, 600);
            this.MinimumSize = new Size(800, 550);
            this.BackColor = bgColor;
            this.ForeColor = textColor;
            this.StartPosition = FormStartPosition.CenterScreen;
            this.FormBorderStyle = FormBorderStyle.None;
            this.DoubleBuffered = true;

            BuildUI();
        }

        private void BuildUI()
        {
            // Title bar
            Panel titleBar = new Panel();
            titleBar.Dock = DockStyle.Top;
            titleBar.Height = 36;
            titleBar.BackColor = Color.FromArgb(5, 5, 5);
            titleBar.Paint += (s, e) =>
            {
                e.Graphics.DrawLine(new Pen(borderColor), 0, 35, this.Width, 35);
                e.Graphics.DrawString("B", new Font("Segoe UI", 13, FontStyle.Bold), Brushes.White, 10, 6);
                e.Graphics.DrawString("ByAzen Launcher", new Font("Segoe UI", 9), new SolidBrush(dimColor), 36, 10);
            };

            // Close button
            Button closeBtn = CreateTitleBarButton("X");
            closeBtn.Location = new Point(this.Width - 45, 0);
            closeBtn.Click += (s, e) => Application.Exit();
            titleBar.Controls.Add(closeBtn);

            // Minimize button
            Button minBtn = CreateTitleBarButton("_");
            minBtn.Location = new Point(this.Width - 90, 0);
            minBtn.Click += (s, e) => this.WindowState = FormWindowState.Minimized;
            titleBar.Controls.Add(minBtn);

            // Log bar
            Panel logBar = new Panel();
            logBar.Dock = DockStyle.Bottom;
            logBar.Height = 28;
            logBar.BackColor = Color.FromArgb(5, 5, 5);

            statusLabel = new Label();
            statusLabel.Dock = DockStyle.Fill;
            statusLabel.Padding = new Padding(16, 0, 0, 0);
            statusLabel.TextAlign = ContentAlignment.MiddleLeft;
            statusLabel.Font = new Font("Consolas", 9);
            statusLabel.ForeColor = dimColor;
            statusLabel.Text = "ByAzen Launcher готов к работе";
            logBar.Controls.Add(statusLabel);

            // Sidebar
            sidebar = new Panel();
            sidebar.Dock = DockStyle.Left;
            sidebar.Width = 200;
            sidebar.BackColor = Color.FromArgb(5, 5, 5);
            sidebar.Padding = new Padding(12, 20, 12, 20);

            // Logo in sidebar
            Label logo = new Label();
            logo.Text = "B";
            logo.Font = new Font("Segoe UI", 28, FontStyle.Bold);
            logo.ForeColor = white;
            logo.Size = new Size(64, 64);
            logo.Location = new Point(68, 20);
            logo.TextAlign = ContentAlignment.MiddleCenter;
            logo.Paint += (s, e) =>
            {
                e.Graphics.DrawRectangle(new Pen(borderColor, 2), 0, 0, 63, 63);
            };
            sidebar.Controls.Add(logo);

            Label title = new Label();
            title.Text = "ByAzen";
            title.Font = new Font("Segoe UI", 16, FontStyle.Bold);
            title.ForeColor = white;
            title.Location = new Point(12, 92);
            title.AutoSize = true;
            sidebar.Controls.Add(title);

            Label version = new Label();
            version.Text = "v1.0.0";
            version.Font = new Font("Segoe UI", 9);
            version.ForeColor = dimColor;
            version.Location = new Point(12, 118);
            version.AutoSize = true;
            sidebar.Controls.Add(version);

            // Navigation buttons
            string[] navItems = { "Главная", "Клиенты", "Настройки" };
            int navY = 160;
            foreach (string item in navItems)
            {
                Button navBtn = CreateNavButton(item);
                navBtn.Location = new Point(12, navY);
                navBtn.Tag = item;
                navBtn.Click += NavButton_Click;
                sidebar.Controls.Add(navBtn);
                navY += 40;
            }

            // Content area
            contentArea = new Panel();
            contentArea.Dock = DockStyle.Fill;
            contentArea.BackColor = bgColor;
            contentArea.Padding = new Padding(30);
            contentArea.AutoScroll = true;

            BuildHomeContent();

            // Add controls in correct order
            this.Controls.Add(contentArea);
            this.Controls.Add(sidebar);
            this.Controls.Add(logBar);
            this.Controls.Add(titleBar);
        }

        private void BuildHomeContent()
        {
            contentArea.Controls.Clear();

            // Hero section
            Panel hero = new Panel();
            hero.Size = new Size(contentArea.Width - 60, 140);
            hero.Location = new Point(30, 30);
            hero.BackColor = panelColor;
            hero.Paint += (s, e) =>
            {
                e.Graphics.DrawRectangle(new Pen(borderColor), 0, 0, hero.Width - 1, hero.Height - 1);
                var heroFont = new Font("Segoe UI", 32, FontStyle.Bold);
                e.Graphics.DrawString("ByAzen", heroFont, Brushes.White, 20, 20);
                e.Graphics.DrawString("Универсальный чит-клиент для Minecraft 1.21.11",
                    new Font("Segoe UI", 11), new SolidBrush(dimColor), 20, 65);
                e.Graphics.DrawString("24 клиента • GUI от Kimiko • Чёрно-белый стиль",
                    new Font("Segoe UI", 9), new SolidBrush(Color.FromArgb(80, 80, 80)), 20, 90);
            };
            contentArea.Controls.Add(hero);

            // Launch card
            Panel launchCard = new Panel();
            launchCard.Size = new Size(contentArea.Width - 60, 90);
            launchCard.Location = new Point(30, 190);
            launchCard.BackColor = panelColor;
            launchCard.Paint += (s, e) =>
            {
                e.Graphics.DrawRectangle(new Pen(borderColor), 0, 0, launchCard.Width - 1, launchCard.Height - 1);
                e.Graphics.DrawString("Minecraft 1.21.11", new Font("Segoe UI", 14, FontStyle.Bold),
                    Brushes.White, 20, 15);
                e.Graphics.DrawString("Fabric + ByAzen Mod", new Font("Segoe UI", 10),
                    new SolidBrush(dimColor), 20, 40);

                // Status dot
                e.Graphics.FillEllipse(new SolidBrush(Color.FromArgb(136, 255, 136)), 22, 62, 8, 8);
                e.Graphics.DrawString("Готов к запуску", new Font("Segoe UI", 9),
                    new SolidBrush(dimColor), 36, 60);
            };

            // Play button
            Button playBtn = new Button();
            playBtn.Text = "▶  ИГРАТЬ";
            playBtn.Font = new Font("Segoe UI", 13, FontStyle.Bold);
            playBtn.Size = new Size(180, 50);
            playBtn.Location = new Point(launchCard.Width - 210, 20);
            playBtn.FlatStyle = FlatStyle.Flat;
            playBtn.BackColor = white;
            playBtn.ForeColor = bgColor;
            playBtn.FlatAppearance.BorderSize = 0;
            playBtn.Cursor = Cursors.Hand;
            playBtn.Click += LaunchButton_Click;
            launchCard.Controls.Add(playBtn);

            contentArea.Controls.Add(launchCard);

            // Features grid
            string[] features = { "24 Клиента", "ClickGUI", "B&W Стиль", "30+ Модулей" };
            string[] featureDescs = { "Kimiko, AstralisGuard...", "От Kimiko • Right Shift", "Элегантный дизайн", "Combat, Visuals..." };
            int featureX = 30;
            for (int i = 0; i < 4; i++)
            {
                Panel featureCard = new Panel();
                featureCard.Size = new Size(175, 80);
                featureCard.Location = new Point(featureX, 310);
                featureCard.BackColor = panelColor;
                featureCard.Paint += (s, e) =>
                {
                    e.Graphics.DrawRectangle(new Pen(borderColor), 0, 0, 174, 79);
                    e.Graphics.DrawString(features[i], new Font("Segoe UI", 10, FontStyle.Bold),
                        Brushes.White, 10, 15);
                    e.Graphics.DrawString(featureDescs[i], new Font("Segoe UI", 8),
                        new SolidBrush(dimColor), 10, 38);
                };
                contentArea.Controls.Add(featureCard);
                featureX += 185;
            }
        }

        private void NavButton_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string tab = btn.Tag.ToString();

            foreach (Control c in sidebar.Controls)
            {
                if (c is Button b && b.Tag is string)
                    b.BackColor = bgColor;
            }
            btn.BackColor = Color.FromArgb(30, 30, 30);

            statusLabel.Text = "Вкладка: " + tab;

            if (tab == "Главная") BuildHomeContent();
            else if (tab == "Клиенты") BuildClientsContent();
            else if (tab == "Настройки") BuildSettingsContent();
        }

        private void BuildClientsContent()
        {
            contentArea.Controls.Clear();

            Label title = new Label();
            title.Text = "Доступные клиенты";
            title.Font = new Font("Segoe UI", 20, FontStyle.Bold);
            title.ForeColor = white;
            title.Location = new Point(30, 20);
            title.AutoSize = true;
            contentArea.Controls.Add(title);

            Label desc = new Label();
            desc.Text = "Переключайся между 24 клиентами прямо в игре через GUI";
            desc.Font = new Font("Segoe UI", 10);
            desc.ForeColor = dimColor;
            desc.Location = new Point(30, 55);
            desc.AutoSize = true;
            contentArea.Controls.Add(desc);

            string[] clients = { "Kimiko", "AstralisGuard", "Cometa", "Cortex", "Energy", "Flower",
                "LexoraVisuals", "Mio", "Nuclear", "Nursultan", "PackStudio", "Pulse",
                "Really", "Rockstar", "Ryzen", "SpaceVisuals", "SystemSRC", "Wexside",
                "ZenitOpus", "Dystopia", "Fading", "Quant", "Zenith", "ByAzen" };

            string[] styles = { "Modern", "Shield", "Minimal", "Aggressive", "Dynamic", "Nature",
                "Crystal", "Minimal", "Aggressive", "Classic", "Technical", "Dynamic",
                "Aggressive", "Stylish", "Technical", "Cosmic", "Technical", "Modern",
                "Classic", "Dark", "Minimal", "Technical", "Stylish", "Modern" };

            int x = 30, y = 90;
            for (int i = 0; i < clients.Length; i++)
            {
                Panel card = new Panel();
                card.Size = new Size(175, 55);
                card.Location = new Point(x, y);
                card.BackColor = i == 0 ? Color.FromArgb(34, 34, 34) : panelColor;
                card.Cursor = Cursors.Hand;
                card.Click += (s, e) =>
                {
                    statusLabel.Text = "Выбран клиент: " + clients[i];
                    card.BackColor = Color.FromArgb(34, 34, 34);
                };
                card.Paint += (s, e) =>
                {
                    e.Graphics.DrawRectangle(new Pen(borderColor), 0, 0, 174, 54);
                    if (i == 0) e.Graphics.FillRectangle(Brushes.White, 0, 0, 3, 54);
                    e.Graphics.DrawString(clients[i], new Font("Segoe UI", 10, FontStyle.Bold),
                        Brushes.White, 12, 8);
                    e.Graphics.DrawString(styles[i], new Font("Segoe UI", 8),
                        new SolidBrush(dimColor), 12, 30);
                };
                contentArea.Controls.Add(card);

                x += 185;
                if (x > 700) { x = 30; y += 65; }
            }
        }

        private void BuildSettingsContent()
        {
            contentArea.Controls.Clear();

            Label title = new Label();
            title.Text = "Настройки";
            title.Font = new Font("Segoe UI", 20, FontStyle.Bold);
            title.ForeColor = white;
            title.Location = new Point(30, 20);
            title.AutoSize = true;
            contentArea.Controls.Add(title);

            string[] settingNames = { "Путь к Minecraft", "Java", "Выделение RAM", "Дефолтный клиент", "Разрешение" };
            string[] settingValues = { "Автоопределение", "Java 21", "4 GB", "Kimiko", "1920x1080" };

            int y = 70;
            for (int i = 0; i < settingNames.Length; i++)
            {
                Panel item = new Panel();
                item.Size = new Size(contentArea.Width - 60, 60);
                item.Location = new Point(30, y);
                item.BackColor = panelColor;
                item.Paint += (s, e) =>
                {
                    e.Graphics.DrawRectangle(new Pen(borderColor), 0, 0, item.Width - 1, 59);
                    e.Graphics.DrawString(settingNames[i], new Font("Segoe UI", 11, FontStyle.Bold),
                        Brushes.White, 20, 12);
                    e.Graphics.DrawString(settingValues[i], new Font("Segoe UI", 10),
                        new SolidBrush(dimColor), item.Width - 180, 18);
                };
                contentArea.Controls.Add(item);
                y += 70;
            }
        }

        private void LaunchButton_Click(object sender, EventArgs e)
        {
            statusLabel.Text = "Запуск Minecraft 1.21.11 с ByAzen...";
            Button btn = (Button)sender;
            btn.Text = "ЗАПУСК...";
            btn.Enabled = false;

            // Try to launch Minecraft
            string mcPath = Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
                ".minecraft", "MinecraftLauncher.exe");

            if (File.Exists(mcPath))
            {
                try
                {
                    Process.Start(mcPath);
                    statusLabel.Text = "Minecraft запущен! Нажми Right Shift для GUI.";
                }
                catch
                {
                    statusLabel.Text = "Ошибка запуска Minecraft.";
                }
            }
            else
            {
                statusLabel.Text = "Minecraft Launcher не найден. Запустите вручную.";
            }

            btn.Text = "▶  ИГРАТЬ";
            btn.Enabled = true;
        }

        private Button CreateTitleBarButton(string text)
        {
            Button btn = new Button();
            btn.Size = new Size(45, 36);
            btn.FlatStyle = FlatStyle.Flat;
            btn.BackColor = Color.FromArgb(5, 5, 5);
            btn.ForeColor = dimColor;
            btn.FlatAppearance.BorderSize = 0;
            btn.FlatAppearance.MouseOverBackColor = text == "X" ? Color.FromArgb(196, 43, 28) : Color.FromArgb(30, 30, 30);
            btn.Text = text;
            btn.Font = new Font("Segoe UI", 10);
            return btn;
        }

        private Button CreateNavButton(string text)
        {
            Button btn = new Button();
            btn.Size = new Size(176, 36);
            btn.FlatStyle = FlatStyle.Flat;
            btn.BackColor = bgColor;
            btn.ForeColor = dimColor;
            btn.FlatAppearance.BorderSize = 0;
            btn.FlatAppearance.MouseOverBackColor = Color.FromArgb(17, 17, 17);
            btn.Text = "   " + text;
            btn.TextAlign = ContentAlignment.MiddleLeft;
            btn.Font = new Font("Segoe UI", 10);
            btn.Cursor = Cursors.Hand;
            return btn;
        }

        // Make form draggable
        protected override void WndProc(ref Message m)
        {
            base.WndProc(ref m);
            if (m.Msg == 0x84) // WM_NCHITTEST
            {
                Point pos = new Point(m.LParam.ToInt32() & 0xFFFF, m.LParam.ToInt32() >> 16);
                pos = this.PointToClient(pos);
                if (pos.Y < 36) m.Result = (IntPtr)2; // HTCAPTION
            }
        }
    }

    static class Program
    {
        [STAThread]
        static void Main()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            Application.Run(new LauncherForm());
        }
    }
}
'@

Write-Host "[1/3] Компиляция C# кода..." -ForegroundColor Cyan

# Find C# compiler
$cscPath = $null
$frameworkPaths = @(
    "C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe",
    "C:\Windows\Microsoft.NET\Framework\v4.0.30319\csc.exe",
    "C:\Windows\Microsoft.NET\Framework64\v3.5\csc.exe"
)

foreach ($path in $frameworkPaths) {
    if (Test-Path $path) {
        $cscPath = $path
        break
    }
}

if (-not $cscPath) {
    Write-Host "[!] C# компилятор не найден!" -ForegroundColor Red
    Write-Host "    Установите .NET Framework 4.0+" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Альтернатива: используйте ByAzen-Launcher.bat как portable EXE" -ForegroundColor Yellow
    exit 1
}

Write-Host "    Компилятор: $cscPath" -ForegroundColor Gray

# Compile
$outputPath = Join-Path $PSScriptRoot "ByAzen-Launcher.exe"
$tempCsFile = Join-Path $env:TEMP "ByAzenLauncher.cs"

Set-Content -Path $tempCsFile -Value $csharpCode -Encoding UTF8

Write-Host "[2/3] Компиляция EXE..." -ForegroundColor Cyan

& $cscPath /target:winexe /out:"$outputPath" /reference:System.dll /reference:System.Drawing.dll /reference:System.Windows.Forms.dll "$tempCsFile" 2>&1

if (Test-Path $outputPath) {
    $size = [math]::Round((Get-Item $outputPath).Length / 1KB, 1)
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "║   Готово! EXE создан: ByAzen-Launcher.exe ($size KB)" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "[!] Ошибка компиляции!" -ForegroundColor Red
    Write-Host "    Используйте ByAzen-Launcher.bat как альтернативу" -ForegroundColor Yellow
}

# Cleanup
Remove-Item $tempCsFile -ErrorAction SilentlyContinue
