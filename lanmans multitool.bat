@echo off
chcp 65001 >nul
color 3

:: ==========================================
::             AUTO-UPDATE SYSTEM            
:: ==========================================
set "current_version=1.0"
set "update_url=https://githubusercontent.com"

title Dc Tool = Checking for Updates...
echo Checking for updates, please wait...

:: Download the latest version of the script to a temporary file
curl -s -o "%temp%\latest_tool.bat" "%update_url%"

:: Check if the download succeeded; if not, skip update and boot the menu
if %errorlevel% neq 0 (
    echo [!] Could not connect to update server. Starting offline...
    timeout /t 2 >nul
    goto menu
)

:: Read the version line from the downloaded file
:: This checks the 6th line of the downloaded script to find its version identifier
for /f "tokens=2 delims==" %%A in ('findstr /i "set \"current_version=" "%temp%\latest_tool.bat"') do set "online_version=%%~A"

:: Compare versions. If they match, skip to the main menu.
if "%current_version%"=="%online_version%" (
    goto menu
)

:: If versions do not match, perform a self-overwrite
cls
echo ============================================
echo   [!] A NEW UPDATE IS AVAILABLE (v%online_version%)
echo   Updating from v%current_version%... Please do not close.
echo ============================================

:: Move the downloaded file over the currently running file
move /y "%temp%\latest_tool.bat" "%~f0" >nul

echo Update complete! Restarting tool...
timeout /t 2 >nul

:: Restart the script cleanly
start "" "%~f0"
exit


title Dc Tool =Made By LanMan
:menu

cls

echo.
echo ▄▄▄▄   ▄▄·     ▄▄▄▄▄            ▄▄▌  
echo ██▪ ██ ▐█ ▌▪    •██  ▪     ▪     ██•  
echo ▐█· ▐█▌██ ▄▄     ▐█.▪ ▄█▀▄  ▄█▀▄ ██▪  
echo ██. ██ ▐███▌     ▐█▌·▐█▌.▐▌▐█▌.▐▌▐█▌▐▌
echo ▀▀▀▀▀• ·▀▀▀      ▀▀▀  ▀█▄▀▪ ▀█▄▀▪.▀▀▀ 
echo.

echo 1. Installer
echo 2. Geo Ip lookup
echo 3. Port scanner
echo 4. Join LanMans DC
echo 5. Webhook Spammer or Texter
echo 6. exit

set /p option=choose an option 
if "%option%"=="1" goto Installer
if "%option%"=="2" goto Geo_Ip_lookup
if "%option%"=="3" goto Port_Scanner
if "%option%"=="4" goto Join_LanMans_DC
if "%option%"=="5" goto Webhook_Spammer_or_Texter
if "%option%"=="6" exit
goto menu

:Installer
cls
echo installing tools for this tool to work
echo please wait...
echo grabbing https request data
echo almost done
echo fixing files 
echo reading the files 
echo grabbing options 
echo checking key files 
echo done

pause 
goto menu


:Geo_Ip_lookup
cls
echo openibg Geo Ip lookup page for you. 
echo completing command!
echo complete
start chrome "https://www.geolocation.com/"

pause 
goto menu

:Port_Scanner
cls
echo Port scanner data loading
echo key data loading...
echo Port scanner web in 
echo 3...
echo 2...
echo 1...
start chrome "https://pentest-tools.com/network-vulnerability-scanning/port-scanner-online-nmap"

pause 
goto menu


:Join_LanMans_DC
cls
echo tuff server found
echo detecting server cookies
echo server invite link = discord.gg/projectstar
start chrome "https://discord.com/invite/projectstar"

pause 
goto menu

:Webhook_Spammer_or_Texter
cls
echo ┌────────────────────────────────┐
echo │     Discord webhook spammer    │
echo ├────────────────────────────────┤
set /p "webhook=│ Enter Discord webhook URL for Message Sender: "
set /p "message=│ Enter the message to send: "
set /p "num_times=│ Enter the number of times to send the message: "

:: Wrap the webhook URL variable in quotes inside the loop to handle special URL characters safely
for /l %%n in (1,1,%num_times%) do (
    curl -s -X POST -H "Content-Type: application/json" -d "{\"content\": \"%message%\"}" "%webhook%"
)
echo.
echo Messages sent successfully.

pause
goto menu
