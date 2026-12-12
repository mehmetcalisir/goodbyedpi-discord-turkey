@ECHO OFF
REM GoodbyeDPI - sadece Discord - Alternatif 3 (Superonline) - Windows hizmeti olarak kurar
REM Bilgisayar her acildiginda arka planda otomatik calisir. Kaldirmak icin hizmet_kaldir.cmd.

REM Yonetici degilse kendini yonetici olarak yeniden baslat
net session >nul 2>&1
IF %errorlevel% NEQ 0 (
  echo Yonetici izni isteniyor...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

PUSHD "%~dp0.."
set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)
IF NOT EXIST "%CD%\%_arch%\goodbyedpi.exe" (
  echo goodbyedpi.exe bulunamadi.
  echo calistir ve hizmet klasorlerini ve discord-listesi.txt dosyasini
  echo GoodbyeDPI Turkiye surumunun klasorune, x86 ve x86_64 klasorlerinin yanina kopyalayin.
  pause
  exit /b 1
)

echo GoodbyeDPI "sadece Discord" hizmeti kuruluyor (Alternatif 3 (Superonline))...
echo Not: Klasoru kurulumdan sonra tasimayin; tasirsaniz hizmeti yeniden kurun.
sc stop "GoodbyeDPI" >nul 2>&1
sc delete "GoodbyeDPI" >nul 2>&1
sc stop WinDivert >nul 2>&1
timeout /t 2 /nobreak >nul
sc create "GoodbyeDPI" binPath= "\"%CD%\%_arch%\goodbyedpi.exe\" --set-ttl 3 --dns-addr 77.88.8.8 --dns-port 1253 --dnsv6-addr 2a02:6b8::feed:0ff --dnsv6-port 1253 --blacklist \"%CD%\discord-listesi.txt\"" start= "auto"
sc description "GoodbyeDPI" "Sadece Discord alan adlari icin DPI atlatma. Alternatif 3 (Superonline)"
sc start "GoodbyeDPI"
echo.
echo Bitti. Discord acilmiyorsa hizmet_kaldir.cmd ile kaldirip baska bir alternatifi deneyin.
pause
POPD
