@echo off
:: ================================================================
::  ByAzen Launcher - Auto EXE Compiler
::  При запуске на Windows создаёт ByAzen-Launcher.exe
::  Работает на Windows 10/11 с .NET Framework 4.0+
:: ================================================================
title ByAzen Launcher
color 0F
mode con: cols=80 lines=30

echo.
echo    ╔════════════════════════════════════════════════════════╗
echo    ║                                                        ║
echo    ║            ByAzen Launcher                              ║
echo    ║            Создание EXE...                              ║
echo    ║                                                        ║
echo    ╚════════════════════════════════════════════════════════╝
echo.

:: Поиск компилятора
set CSC=
if exist "%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if exist "%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe" set CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe

if "%CSC%"=="" (
    echo    [!] .NET Framework не найден!
    echo    Установите: https://dotnet.microsoft.com/download/dotnet-framework
    pause
    exit /b 1
)

echo    [+] Компилятор найден
echo    [*] Компиляция ByAzen-Launcher.exe...

:: Создаём C# source
set CS=%TEMP%\ByAzen_%RANDOM%.cs

> "%CS%" (
echo using System;
echo using System.Diagnostics;
echo using System.Drawing;
echo using System.Windows.Forms;
echo using System.IO;
echo using System.Drawing.Drawing2D;
echo using System.Runtime.InteropServices;
echo namespace ByAzen{
echo class L:Form{
echo Color bg=Color.FromArgb(10,10,10),p=Color.FromArgb(20,20,20),b=Color.FromArgb(42,42,42),w=Color.White,d=Color.FromArgb(100,100,100);
echo Label st;string sc="Kimiko";
echo [DllImport("user32.dll")]static extern int SendMessage(IntPtr h,int m,int p1,int p2);
echo [DllImport("user32.dll")]static extern bool ReleaseCapture();
echo public L(){Text="ByAzen v1.0.0";Size=new Size(900,600);BackColor=bg;ForeColor=w;StartPosition=FormStartPosition.CenterScreen;FormBorderStyle=FormBorderStyle.None;DoubleBuffered=true;UI();}
echo void UI(){
echo var tb=new Panel{Dock=DockStyle.Top,Height=36,BackColor=Color.FromArgb(5,5,5)};
echo tb.Paint+=(s,e)=^>{e.Graphics.DrawLine(new Pen(b),0,35,Width,35);e.Graphics.FillRectangle(Brushes.White,8,8,20,20);e.Graphics.DrawString("B",new Font("Segoe UI",12,FontStyle.Bold),Brushes.Black,11,10);e.Graphics.DrawString("ByAzen Launcher",new Font("Segoe UI",9),new SolidBrush(d),36,10);};
echo var cl=new Button{Size=new Size(45,36),FlatStyle=FlatStyle.Flat,BackColor=Color.FromArgb(5,5,5),ForeColor=d,Text="X",Font=new Font("Segoe UI",10)};cl.FlatAppearance.BorderSize=0;cl.FlatAppearance.MouseOverBackColor=Color.FromArgb(196,43,28);cl.Click+=(s,e)=^>Close();cl.Location=new Point(Width-45,0);tb.Controls.Add(cl);
echo var lb=new Panel{Dock=DockStyle.Bottom,Height=28,BackColor=Color.FromArgb(5,5,5)};
echo st=new Label{Dock=DockStyle.Fill,Font=new Font("Consolas",9),ForeColor=d,Text="ByAzen Launcher готов к работе"};lb.Controls.Add(st);
echo var sb=new Panel{Dock=DockStyle.Left,Width=200,BackColor=Color.FromArgb(5,5,5)};
echo var lg=new Panel{Size=new Size(64,64),Location=new Point(68,20),BackColor=Color.FromArgb(20,20,20)};
echo lg.Paint+=(s,e)=^>{e.Graphics.DrawRectangle(new Pen(b,2),0,0,63,63);e.Graphics.DrawString("B",new Font("Segoe UI",28,FontStyle.Bold),Brushes.White,14,10);};sb.Controls.Add(lg);
echo sb.Controls.Add(new Label{Text="ByAzen",Font=new Font("Segoe UI",16,FontStyle.Bold),ForeColor=w,Location=new Point(12,92),AutoSize=true});
echo sb.Controls.Add(new Label{Text="v1.0.0",Font=new Font("Segoe UI",9),ForeColor=d,Location=new Point(12,118),AutoSize=true});
echo string[]tn={"Главная","Клиенты","Настройки"};int ty=160;
echo foreach(var t in tn){var btn=new Button{Size=new Size(176,36),Location=new Point(12,ty),FlatStyle=FlatStyle.Flat,BackColor=bg,ForeColor=d,Text="  "+t,TextAlign=ContentAlignment.MiddleLeft,Font=new Font("Segoe UI",10),Cursor=Cursors.Hand,Tag=t};btn.FlatAppearance.BorderSize=0;btn.FlatAppearance.MouseOverBackColor=Color.FromArgb(17,17,17);if(t=="Главная"){btn.BackColor=Color.FromArgb(30,30,30);btn.ForeColor=w;}
echo btn.Click+=(ss,ee)=^>{foreach(Control c in sb.Controls)if(c is Button bb){bb.BackColor=bg;bb.ForeColor=d;}var bt=(Button)ss;bt.BackColor=Color.FromArgb(30,30,30);bt.ForeColor=w;ct.Tag=t;ct.Invalidate();};sb.Controls.Add(btn);ty+=40;}
echo var ct=new Panel{Dock=DockStyle.Fill,BackColor=bg,Tag="Главная"};
echo ct.Paint+=(s,e)=^>Paint(ct,e);
echo Controls.Add(ct);Controls.Add(sb);Controls.Add(lb);Controls.Add(tb);}
echo void Paint(Panel ct,PaintEventArgs e){var g=e.Graphics;g.SmoothingMode=SmoothingMode.AntiAlias;var t=ct.Tag as string;
echo if(t=="Главная"){using(var br=new SolidBrush(p)){g.FillRectangle(br,30,20,ct.Width-60,120);}
echo g.DrawString("ByAzen",new Font("Segoe UI",32,FontStyle.Bold),Brushes.White,50,35);
echo g.DrawString("Универсальный чит-клиент для Minecraft 1.21.11",new Font("Segoe UI",11),new SolidBrush(d),50,80);
echo g.DrawString("24 клиента * GUI от Kimiko * Чёрно-белый стиль",new Font("Segoe UI",9),new SolidBrush(Color.FromArgb(80,80,80)),50,100);
echo using(var br=new SolidBrush(p)){g.FillRectangle(br,30,160,ct.Width-60,80);}
echo g.DrawString("Minecraft 1.21.11",new Font("Segoe UI",14,FontStyle.Bold),Brushes.White,50,175);
echo g.DrawString("Fabric + ByAzen Mod",new Font("Segoe UI",10),new SolidBrush(d),50,200);
echo g.FillEllipse(new SolidBrush(Color.FromArgb(136,255,136)),52,222,8,8);
echo g.DrawString("Готов к запуску",new Font("Segoe UI",9),new SolidBrush(d),66,220);
echo using(var br=new SolidBrush(w)){g.FillRectangle(br,ct.Width-210,180,170,45);}
echo g.DrawString("ИГРАТЬ",new Font("Segoe UI",12,FontStyle.Bold),new SolidBrush(bg),ct.Width-185,195);
echo string[]fn={"24 Клиента","ClickGUI","B^W Стиль","30+ Модулей"};string[]fd={"Kimiko, AstralisGuard...","От Kimiko","Элегантный","Combat, Visuals..."};
echo for(int i=0;i^<4;i++){int fx=30+i*185;using(var br=new SolidBrush(p)){g.FillRectangle(br,fx,260,175,70);}g.DrawString(fn[i],new Font("Segoe UI",10,FontStyle.Bold),Brushes.White,fx+10,275);g.DrawString(fd[i],new Font("Segoe UI",8),new SolidBrush(d),fx+10,295;}}
echo else if(t=="Клиенты"){g.DrawString("Клиенты",new Font("Segoe UI",20,FontStyle.Bold),Brushes.White,30,20);
echo string[]cn={"Kimiko","AstralisGuard","Cometa","Cortex","Energy","Flower","Lexora","Mio","Nuclear","Nursultan","PackStudio","Pulse","Really","Rockstar","Ryzen","SpaceVisuals","SystemSRC","Wexside","ZenitOpus","Dystopia","Fading","Quant","Zenith","ByAzen"};
echo string[]cs={"Modern","Shield","Minimal","Aggressive","Dynamic","Nature","Crystal","Minimal","Aggressive","Classic","Technical","Dynamic","Aggressive","Stylish","Technical","Cosmic","Technical","Modern","Classic","Dark","Minimal","Technical","Stylish","Modern"};
echo for(int i=0;i^<24;i++){int cx=30+(i%%4)*185,cy=50+(i/4)*55;Color bc=i==0?Color.FromArgb(34,34,34):p;using(var br=new SolidBrush(bc)){g.FillRectangle(br,cx,cy,175,48);}if(i==0)g.FillRectangle(Brushes.White,cx,cy,3,48);g.DrawString(cn[i],new Font("Segoe UI",10,FontStyle.Bold),Brushes.White,cx+10,cy+8);g.DrawString(cs[i],new Font("Segoe UI",8),new SolidBrush(d),cx+10,cy+26);}}
echo else{g.DrawString("Настройки",new Font("Segoe UI",20,FontStyle.Bold),Brushes.White,30,20);
echo string[]sn={"Путь к Minecraft","Java","RAM","Клиент","Разрешение"};string[]sv={"Авто","21+","4 GB","Kimiko","1920x1080"};
echo for(int i=0;i^<5;i++){int sy=60+i*60;using(var br=new SolidBrush(p)){g.FillRectangle(br,30,sy,ct.Width-60,50);}g.DrawString(sn[i],new Font("Segoe UI",11,FontStyle.Bold),Brushes.White,50,sy+10);g.DrawString(sv[i],new Font("Segoe UI",10),new SolidBrush(d),ct.Width-150,sy+13);}}}
echo protected override void OnMouseDown(MouseEventArgs e){base.OnMouseDown(e);if(e.Y^<36){ReleaseCapture();SendMessage(Handle,0xA1,2,0);}}
echo protected override void OnMouseClick(MouseEventArgs e){base.OnMouseClick(e);if(e.X^>Width-210^&^&e.X^<Width-40^&^&e.Y^>180^&^&e.Y^<225){st.Text="Запуск...";string mp=Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),".minecraft","MinecraftLauncher.exe");if(File.Exists(mp))try{Process.Start(mp);st.Text="Запущен! Right Shift=GUI";}catch{st.Text="Ошибка";}else st.Text="MC не найден";}}
echo }static class P{[STAThread]static void Main(){Application.EnableVisualStyles();Application.Run(new L());}}
echo }
)

:: Компиляция
"%CSC%" /nologo /target:winexe /out:"%~dp0ByAzen-Launcher.exe" /r:System.dll /r:System.Drawing.dll /r:System.Windows.Forms.dll "%CS%" 2>nul

:: Результат
if exist "%~dp0ByAzen-Launcher.exe" (
    del "%CS%" 2>nul
    echo.
    echo    ╔════════════════════════════════════════════════════════╗
    echo    ║                                                        ║
    echo    ║   ✅  ByAzen-Launcher.exe СОЗДАН!                      ║
    echo    ║                                                        ║
    echo    ║   Настоящий Windows .exe с GUI лаунчером              ║
    echo    ║                                                        ║
    echo    ╚════════════════════════════════════════════════════════╝
    echo.
    echo    [*] Запуск...
    start "" "%~dp0ByAzen-Launcher.exe"
) else (
    echo.
    echo    [!] Ошибка компиляции
    del "%CS%" 2>nul
)

echo.
pause
