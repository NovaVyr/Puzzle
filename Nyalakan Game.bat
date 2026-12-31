@echo off
title Game Jigsaw - jangan ditutup selama bermain
cd /d "%~dp0"
set "PY="
py -3 --version >nul 2>&1 && set "PY=py -3"
if not defined PY python --version >nul 2>&1 && set "PY=python"
if not defined PY (
  echo Python tidak ditemukan di laptop ini. Kirim foto jendela ini ke Claude.
  pause
  exit /b
)
echo.
echo  Laptop : http://localhost:8000
%PY% -c "import socket; s=socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.connect(('192.168.1.1', 80)); print('  HP     : http://' + s.getsockname()[0] + ':8000')" 2>nul
echo.
echo  Jangan tutup jendela ini selama bermain. Kalau sudah selesai, tutup saja.
echo.
start "" http://localhost:8000
%PY% -m http.server 8000
echo.
echo Server berhenti. Kalau tadi muncul tulisan error, kirim fotonya ke Claude.
pause
