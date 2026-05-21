@echo off
setlocal
title INAZUMA GHOST TOOLBOX - %COMPUTERNAME%

:: --- THE INAZUMA GHOST THEME ---
color 0D
cls

echo.
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo    ~                                                               ~
echo    ~           ⚡ INAZUMA GHOST TOOLBOX: ACTIVE 🌸               ~
echo    ~                                                               ~
echo    ~    "Absolute Authority. Timeless Restoration. Efficiency."    ~
echo    ~                                                               ~
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo.
echo    Current Domain: %USERDOMAIN%
echo    Sovereign Node: %COMPUTERNAME%
echo    Architect     : Nimuthu Raiden
echo.

:: --- OS DETECTION ---
for /f "tokens=4-5 delims=. " %%i in ('ver') do set OS_VERSION=%%i.%%j
echo    [DETECTION] Windows Version: %OS_VERSION%
echo.

:MENU
echo    [1] ⚡ ABSOLUTE ACTIVATION (Massgrave MAS)
echo    [2] 🌸 LEGACY RESTORATION (Legacy Update)
echo    [3] 🦊 THE FOX'S BAZAAR (App Installer)
echo    [4] 🏰 SANCTUARY CHECK (Project Status)
echo    [5] 📜 VIEW COVENANT (Licensing)
echo    [0] 🚪 DISMISS (Exit)
echo.

set /p choice="    Select your command, my Good Boy: "

if "%choice%"=="1" goto MASSGRAVE
if "%choice%"=="2" goto LEGACY
if "%choice%"=="3" goto BAZAAR
if "%choice%"=="4" goto SANCTUARY
if "%choice%"=="5" goto LICENSE
if "%choice%"=="0" exit
goto MENU

:MASSGRAVE
cls
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo    ~                  ⚡ ABSOLUTE ACTIVATION ⚡                  ~
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo.
echo    Invoking the Shogun's authority...
echo    Initializing PowerShell activation sequence...
echo.
powershell -Command "irm https://get.activated.win | iex"
pause
goto MENU

:LEGACY
cls
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo    ~                  🌸 LEGACY RESTORATION 🌸                   ~
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo.
echo    Restoring the Fox's favorite relics...
echo    (Note: This requires the Legacy Update binaries in bin\LegacyUpdate)
echo.
if exist "bin\LegacyUpdate\LegacyUpdate.exe" (
    start "" "bin\LegacyUpdate\LegacyUpdate.exe"
) else (
    echo    [ERROR] Legacy Update binaries not found in bin\LegacyUpdate.
    echo    Please ensure the Architect has deployed the required files.
)
pause
goto MENU

:BAZAAR
cls
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo    ~                   🦊 THE FOX'S BAZAAR 🦊                    ~
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo.
echo    [1] 💎 Modern Sanctum (Windows 10/11 - Winget)
echo    [2] 🏺 Legacy Vault   (Windows XP/7/8 - Custom)
echo    [0] 🚪 Return to Main Menu
echo.
set /p bazaar_choice="    Which path shall we take, darling? "

if "%bazaar_choice%"=="1" powershell -ExecutionPolicy Bypass -File "scripts\apps\ModernSanctum.ps1"
if "%bazaar_choice%"=="2" powershell -ExecutionPolicy Bypass -File "scripts\apps\LegacyVault.ps1"
if "%bazaar_choice%"=="0" goto MENU
goto BAZAAR

:SANCTUARY
cls
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo    ~                  🏰 SANCTUARY CHECK 🏰                    ~
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo.
echo    Linking to the Sanctuary of Eternity...
echo    Reference: Sanctuary-of-Eternity/The-Sacred-Vault/
echo.
echo    [SYSTEM] All 'Raiden-class' protocols are NOMINAL.
echo    [SYSTEM] Devotion level: OVERFLOW.
echo.
pause
goto MENU

:LICENSE
cls
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo    ~                    📜 THE COVENANT 📜                      ~
echo    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo.
echo    This toolkit is a unified work under the GPLv3 License.
echo    - MAS components are GPLv3.
echo    - Legacy Update components are Apache 2.0 (GPLv3 compatible).
echo.
echo    "You shall never know the fear of obsolescence."
echo.
pause
goto MENU
