@echo off
rem Ustawia PY (polecenie Pythona) i BUNDLED=1, gdy to Python dołączony do paczki. Wołane z zainstaluj.bat i odinstaluj.bat.
rem Bez dołączonego Pythona: 64-bitowy 3.11-3.14 z systemu (dla nowszych UnityPy i lz4 mogą nie mieć gotowych paczek).
set "PY="
set "BUNDLED="
if exist "%~dp0..\python\python.exe" goto bundled
set "PYTHON_MANAGER_AUTOMATIC_INSTALL=false"
set "CHECK=import sys; sys.exit(not ((3, 11) <= sys.version_info[:2] <= (3, 14) and sys.maxsize > 2**32))"
python -c "%CHECK%" >nul 2>&1
if not errorlevel 1 set "PY=python"
if defined PY exit /b 0
for %%v in (3.14 3.13 3.12 3.11) do if not defined PY (
  py -%%v -c "%CHECK%" >nul 2>&1 && set "PY=py -%%v"
)
if defined PY exit /b 0
echo.
echo Nie znaleziono zgodnego Pythona (64-bitowy, wersja od 3.11 do 3.14).
echo Najprościej: pobierz plik ZeroParades_PL-...zip z zakładki Releases - ma Pythona w środku:
echo   https://github.com/vQass/ZeroParades_PL/releases/latest
echo Rozpakuj go w całości i uruchom ten plik ponownie.
exit /b 1
:bundled
set PY="%~dp0..\python\python.exe"
set "BUNDLED=1"
exit /b 0
