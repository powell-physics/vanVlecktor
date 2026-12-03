@echo off
cd /d "%~dp0"
echo ============================================
echo   vanVlecktor - build Windows executable
echo ============================================
echo [1/3] Installing dependencies (pinned PySide6, numpy, PyInstaller)...
rem PySide6 is pinned to 6.12.0: PyInstaller 6.22 does not bundle PySide6 6.12.1 correctly
python -m pip uninstall -y PySide6_Pdf PySide6_WebEngine >nul 2>&1
python -m pip install -r requirements.txt pyinstaller "PySide6==6.12.0" "PySide6_Essentials==6.12.0" "PySide6_Addons==6.12.0" "shiboken6==6.12.0"
if errorlevel 1 goto err
echo [2/3] Building vanVlecktor.exe (this takes 1-3 minutes)...
python -m PyInstaller --noconfirm --clean --onefile --windowed --name vanVlecktor main.py
if errorlevel 1 goto err
copy /y dist\vanVlecktor.exe vanVlecktor.exe >nul
echo [3/3] Done!  %~dp0vanVlecktor.exe
echo You can double-click vanVlecktor.exe, or drag a .cif/.xyz file onto it.
pause
exit /b 0
:err
echo.
echo Build FAILED. Make sure Python is installed and "python" works in cmd.
pause
exit /b 1
