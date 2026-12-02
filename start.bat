@echo off
setlocal
cd /d "%~dp0"
set "PATH=%~dp0node;%PATH%"

if not exist "%~dp0app\node_modules\@deepseek-ai\dsh\lib\bin.js" (
  echo DSH files not found. Extract the whole archive and run start.bat again.
  pause
  exit /b 1
)

echo Starting DeepSeek Harness. The browser will open automatically.
echo To stop, press Ctrl + C in this window.
echo.
"%~dp0node\node.exe" "%~dp0app\node_modules\@deepseek-ai\dsh\lib\bin.js" web

echo.
echo Harness stopped.
pause
