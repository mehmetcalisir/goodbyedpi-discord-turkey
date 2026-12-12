@ECHO OFF
REM GoodbyeDPI - sadece Discord - Alternatif 3 (Superonline)
REM DPI atlatma yalnizca discord-listesi.txt'deki alan adlarina uygulanir; oyunlar ve diger siteler ellenmez.
REM Bu pencere ACIK KALDIGI SURECE calisir. Kapatinca durur.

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
set "LISTE=%CD%\discord-listesi.txt"
IF NOT EXIST "%CD%\%_arch%\goodbyedpi.exe" (
  echo goodbyedpi.exe bulunamadi.
  echo calistir ve hizmet klasorlerini ve discord-listesi.txt dosyasini
  echo GoodbyeDPI Turkiye surumunun klasorune, x86 ve x86_64 klasorlerinin yanina kopyalayin.
  pause
  exit /b 1
)

REM Onceki calistirmadan takili kalmis WinDivert surucusunu temizle ("Error opening filter" hatasinin sebebi)
sc stop WinDivert >nul 2>&1
timeout /t 2 /nobreak >nul

title GoodbyeDPI - sadece Discord - Alternatif 3 (Superonline)
echo GoodbyeDPI sadece Discord icin calisiyor (Alternatif 3 (Superonline)).
echo Kapatmak icin bu pencereyi kapatin.
echo.
"%_arch%\goodbyedpi.exe" --set-ttl 3 --dns-addr 77.88.8.8 --dns-port 1253 --dnsv6-addr 2a02:6b8::feed:0ff --dnsv6-port 1253 --blacklist "%LISTE%"

echo.
echo ------------------------------------------------------------
echo GoodbyeDPI durdu. Discord acilmiyorsa baska bir alternatifi deneyin.
echo ------------------------------------------------------------
pause
POPD
