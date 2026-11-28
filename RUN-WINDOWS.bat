@echo off
title WeatherGPT
cd /d "%~dp0"
where node >nul 2>nul || (echo Node.js is not installed. Download it from https://nodejs.org ^(LTS^) and run this again. & pause & exit /b 1)
if not exist node_modules\concurrently (
  echo Installing packages ^(first time only, needs internet, 3-5 minutes^)...
  call npm run install:all
)
start "" http://localhost:5173
call npm run dev
pause
