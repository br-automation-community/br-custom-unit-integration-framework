@echo off
set currDirPackage=%~dp0
PowerShell.exe -ExecutionPolicy Bypass -File %currDirPackage%AutoGenerate.ps1
pause