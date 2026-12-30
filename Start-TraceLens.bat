@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>&1
if not errorlevel 1 goto usepy
where python >nul 2>&1
if not errorlevel 1 goto usepython
echo Python was not found. Install Python 3 and try again.
pause
goto :eof

:usepy
start "" http://127.0.0.1:4173
py -m http.server 4173
goto :eof

:usepython
start "" http://127.0.0.1:4173
python -m http.server 4173
endlocal
