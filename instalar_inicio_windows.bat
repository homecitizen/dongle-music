@echo off
REM ==========================================================================
REM  instalar_inicio_windows.bat
REM  Crea un acceso directo en la carpeta "Inicio" de Windows para que el
REM  puente (win_music_bridge.py) arranque solo al iniciar sesion, en una
REM  ventana minimizada.
REM
REM  Uso:
REM    instalar_inicio_windows.bat              -> crea el acceso directo
REM    instalar_inicio_windows.bat desinstalar  -> lo borra
REM ==========================================================================
setlocal
cd /d "%~dp0"

set "LNK=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Dongle Music Bridge.lnk"

if /I "%~1"=="desinstalar" (
    if exist "%LNK%" (
        del "%LNK%"
        echo Acceso directo eliminado: "%LNK%"
    ) else (
        echo No habia ningun acceso directo que borrar.
    )
    goto :fin
)

if not exist "%~dp0win_music_bridge.py" (
    echo [ERROR] No encuentro win_music_bridge.py junto a este script.
    goto :fin
)

REM El acceso directo lanza iniciar_windows.bat minimizado (WindowStyle 7)
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$s = (New-Object -ComObject WScript.Shell).CreateShortcut($env:LNK);" ^
  "$s.TargetPath = $env:ComSpec;" ^
  "$s.Arguments = '/c \"\"%~dp0iniciar_windows.bat\"\"';" ^
  "$s.WorkingDirectory = '%~dp0';" ^
  "$s.WindowStyle = 7;" ^
  "$s.Description = 'Apple Music -> Dongle ESP32-S3 (puente)';" ^
  "$s.Save()"

if exist "%LNK%" (
    echo Listo. El puente se iniciara al entrar en Windows.
    echo Acceso directo: "%LNK%"
    echo Para quitarlo:  instalar_inicio_windows.bat desinstalar
) else (
    echo [ERROR] No se pudo crear el acceso directo.
)

:fin
endlocal
pause
