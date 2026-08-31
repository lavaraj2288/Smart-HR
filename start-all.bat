@echo off
title SmartHR Launcher
echo ===================================================
echo       Starting SmartHR Fullstack System
echo ===================================================
echo.

echo [1/3] Starting Python ML Microservice (Port 5000)...
start "SmartHR - ML Service" cmd /k "cd employee-ML && python app.py"

echo [2/3] Starting Node.js Backend API (Port 3000)...
start "SmartHR - Backend API" cmd /k "cd employee-backend && npm run dev"

echo [3/3] Starting React Frontend (Vite)...
start "SmartHR - Frontend" cmd /k "cd smarthr-attritionrediction-main && npm run dev"

echo.
echo ===================================================
echo All services are launching in separate windows!
echo - ML Microservice: http://127.0.0.1:5000
echo - Backend API:     http://localhost:3000
echo - Frontend:        http://localhost:5173 (or port printed in terminal)
echo ===================================================
pause
