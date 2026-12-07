@echo off
setlocal
set "ROOT=%~dp0"
set "LARAVEL=%ROOT%laravel-cbir"
set "PYTHON=%ROOT%python-cbir"

if not exist "%LARAVEL%\artisan" (
  echo Folder Laravel tidak ditemukan: "%LARAVEL%"
  pause
  exit /b 1
)
if not exist "%PYTHON%\app.py" (
  echo File app.py tidak ditemukan: "%PYTHON%"
  pause
  exit /b 1
)
if not exist "%PYTHON%\venv\Scripts\activate.bat" (
  echo Virtual environment Python belum dibuat.
  echo Ikuti bagian C pada PANDUAN-INSTALASI-TEMAN.txt terlebih dahulu.
  pause
  exit /b 1
)

start "Laravel Server" /D "%LARAVEL%" cmd /k "php artisan serve"
start "Python CBIR Server" /D "%PYTHON%" cmd /k "call venv\Scripts\activate.bat && python app.py"
echo Server Laravel dan Python sudah dibuka di jendela masing-masing.
