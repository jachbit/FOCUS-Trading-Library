@echo off
title F.O.C.U.S. Trading Library - backup
cd /d "%~dp0"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set TS=%%i
if not exist backups mkdir backups
copy "index.html" "backups\index_%TS%.html" >nul && echo   [OK] index.html
copy "books.js" "backups\books_%TS%.js" >nul && echo   [OK] books.js
copy "books_local.js" "backups\books_local_%TS%.js" >nul && echo   [OK] books_local.js
copy "README.md" "backups\README_%TS%.md" >nul && echo   [OK] README.md
copy "start.bat" "backups\start_%TS%.bat" >nul && echo   [OK] start.bat
