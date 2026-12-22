@echo off
rem SPDX-License-Identifier: MIT
setlocal
pushd "%~dp0" || exit /b 1
echo Close the game before uninstalling DLSS for GTX.
set "failed=0"
if exist "dxgi.dll" del /f /q "dxgi.dll"
if exist "dxgi.dll" set "failed=1"
if exist "OptiScaler.ini" del /f /q "OptiScaler.ini"
if exist "OptiScaler.ini" set "failed=1"
if exist "plugins\OptiPatcher.asi" del /f /q "plugins\OptiPatcher.asi"
if exist "plugins\OptiPatcher.asi" set "failed=1"
if exist "licenses\OptiScaler-GPL-3.0.txt" del /f /q "licenses\OptiScaler-GPL-3.0.txt"
if exist "licenses\OptiScaler-GPL-3.0.txt" set "failed=1"
if exist "licenses\OptiPatcher-MIT.txt" del /f /q "licenses\OptiPatcher-MIT.txt"
if exist "licenses\OptiPatcher-MIT.txt" set "failed=1"
if exist "licenses\Source.txt" del /f /q "licenses\Source.txt"
if exist "licenses\Source.txt" set "failed=1"
if exist "licenses\DLSS-for-GTX-MIT.txt" del /f /q "licenses\DLSS-for-GTX-MIT.txt"
if exist "licenses\DLSS-for-GTX-MIT.txt" set "failed=1"
if "%failed%"=="1" (
  echo Some files could not be removed. Close the game and retry.
  popd
  pause
  exit /b 1
)
if exist "Uninstall.sh" del /f /q "Uninstall.sh"
rmdir plugins 2>nul
rmdir licenses 2>nul
echo DLSS for GTX files removed. Restore any files backed up before installation.
popd
endlocal
del /q "%~f0"
