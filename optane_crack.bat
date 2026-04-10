@echo off
echo ============================================
echo   OPTANE PSID REVERT - PORTABLE
echo ============================================
echo.

cd /d %~dp0

echo [1] Downloading portable Intel MAS...
powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/theBullfish/optane-tools/main/imas_portable.zip' -OutFile '%TEMP%\imas_portable.zip'"
if not exist "%TEMP%\imas_portable.zip" (
    echo DOWNLOAD FAILED. Trying alternate...
    powershell -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; (New-Object Net.WebClient).DownloadFile('https://raw.githubusercontent.com/theBullfish/optane-tools/main/imas_portable.zip','%TEMP%\imas_portable.zip')"
)

echo [2] Extracting...
powershell -Command "Expand-Archive -Path '%TEMP%\imas_portable.zip' -DestinationPath '%TEMP%\imas' -Force"

set IMAS=%TEMP%\imas\IntelMAS.exe
echo Using: %IMAS%

echo.
echo [3] Scanning for Intel SSDs...
"%IMAS%" show -intelssd
echo.

echo [4] Full drive info...
"%IMAS%" show -a -intelssd 0
echo.

echo [5] PSID = Serial Number...
"%IMAS%" start -f -intelssd 0 -psidrevert BTBT901417EA016N
echo.

echo [6] PSID = EUI64...
"%IMAS%" start -f -intelssd 0 -psidrevert 5CD2E4E81733O100
echo.

echo [7] PSID = CT...
"%IMAS%" start -f -intelssd 0 -psidrevert UGXGE01X6DQBNH
echo.

echo [8] PSID = SA...
"%IMAS%" start -f -intelssd 0 -psidrevert J76434200
echo.

echo ============================================
echo   DONE - TAKE A PHOTO OF THIS SCREEN
echo ============================================
pause
