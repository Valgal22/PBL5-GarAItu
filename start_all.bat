@echo off
setlocal

echo ==================================================
echo Checking Node-RED status...
:: Check for port 1880 explicitly to avoid matching PIDs
netstat -an | findstr /C:":1880 " >nul
if errorlevel 1 (
    echo Node-RED is not running. Starting Node-RED...
    start "Node-RED" node-red
) else (
    echo Node-RED is already running.
)
echo ==================================================

echo.
echo Starting Flask Server (Face Server)...
cd proyecto_faces\face_server
start "Flask Server" python app.py
cd ..\..

echo.
echo Starting TTS Server...
cd TTS-GarAItu
start "TTS Server" uvicorn server:app --host 0.0.0.0 --port 8000
cd ..

echo.
echo Starting REST API (Spring Boot)...
cd Rest-GarAItu
start "REST API" mvnw spring-boot:run
cd ..

echo.
echo Starting Memorylens Application...
cd Memorylens
start "Memorylens App" cmd /c "run.bat desktop"
cd ..

echo.
echo ==================================================
echo All services have been triggered.
echo Please check the individual windows for status.
echo ==================================================
pause
