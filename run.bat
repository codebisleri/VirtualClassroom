@echo off
echo =======================================================
echo     Starting Virtual Classroom Application...
echo =======================================================

echo.
echo [1/2] Starting Backend Server (Port 5000)...
start "Backend Server" cmd /k "cd React\server && npm start"

echo [2/2] Starting Frontend Server (Port 5173)...
start "Frontend Server" cmd /k "cd React\VirtualClassRoom && npm run dev"

echo.
echo Both servers are launching in separate windows!
echo You can close this window now.
exit
