@echo off
rem ??????????? install.cmd -List / -Plugin <name>
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
