@echo off
rem Przywraca oryginalne pliki gry z kopii w backup\ (albo: Steam -> Sprawdz spojnosc plikow gry).
chcp 65001 >nul
cd /d "%~dp0"
if not exist "tools\znajdz_pythona.bat" (
  echo Brakuje plikow paczki. Rozpakuj caly plik zip do folderu i uruchom ten plik stamtad.
  goto end
)
set "GAME=%~1"
if "%GAME%"=="" set /p "GAME=Podaj folder gry (zawiera ZeroParades_Data): "
if defined GAME set "GAME=%GAME:"=%"
call tools\znajdz_pythona.bat || goto end
%PY% tools\install.py --game "%GAME%" --restore
:end
rem po dwukliku okno nie znika, zanim da się przeczytać wynik
if "%~1"=="" pause
