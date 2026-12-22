@echo off
cd /d "f:\game 3d car"
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost:5173/' -UseBasicParsing -TimeoutSec 2; if ($r.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }"
if %errorlevel%==0 (
  echo APEX HORIZON is already running at http://localhost:5173/
  start "" "http://localhost:5173/"
  exit /b 0
)
echo Starting APEX HORIZON 3D Car Racing Server on http://localhost:5173 ...
start "" /b cmd /c "npx vite --port 5173 --host --bypass-lock"
timeout /t 3 /nobreak >nul
start "" "http://localhost:5173/"
echo Server is running at http://localhost:5173/ - Keep this window open while playing.
pause >nul
