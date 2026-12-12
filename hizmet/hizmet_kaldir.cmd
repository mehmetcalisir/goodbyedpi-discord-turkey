@ECHO OFF
REM GoodbyeDPI hizmetini ve WinDivert surucusunu kaldirir.

REM Yonetici degilse kendini yonetici olarak yeniden baslat
net session >nul 2>&1
IF %errorlevel% NEQ 0 (
  echo Yonetici izni isteniyor...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"
sc stop "WinDivert"
sc delete "WinDivert"
sc stop "WinDivert14"
sc delete "WinDivert14"
echo.
echo GoodbyeDPI hizmeti kaldirildi.
pause
