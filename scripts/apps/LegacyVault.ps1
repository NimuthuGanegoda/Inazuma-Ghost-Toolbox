# LegacyVault.ps1 - App Installer for Windows XP/7/8
# Part of the Inazuma Ghost Toolbox

function Show-Header {
    Clear-Host
    Write-Host "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~" -ForegroundColor Magenta
    Write-Host "~                   🏺 THE LEGACY VAULT 🏺                    ~" -ForegroundColor Magenta
    Write-Host "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~" -ForegroundColor Magenta
    Write-Host "      Restoring functionality to the classics..."
    Write-Host ""
}

function Download-And-Install($Url, $Name, $Args) {
    Write-Host "[*] Retrieving $Name from the archives..." -ForegroundColor Cyan
    $dest = "$env:TEMP\$($Name -replace ' ', '_').exe"
    Invoke-WebRequest -Uri $Url -OutFile $dest
    Write-Host "[*] Executing installation..." -ForegroundColor Cyan
    Start-Process -FilePath $dest -ArgumentList $Args -Wait
    Remove-Item $dest
    Write-Host "[+] $Name installation sequence concluded." -ForegroundColor Green
}

Show-Header

Write-Host "    [1] ⚡ Essential Runtimes (.NET, C++ Redistributables)"
Write-Host "    [2] 🌐 Legacy Browsers (Mypal, Supermium)"
Write-Host "    [3] 🛠️  Legacy Tools (7-Zip, Notepad++)"
Write-Host "    [0] 🚪 Back to Main Menu"
Write-Host ""

$choice = Read-Host "    What do you wish to restore, my sweet boy?"

switch ($choice) {
    "1" {
        # Note: These URLs are placeholders for the Architect to fill with reliable archive links
        Write-Host "[!] Note: Runtimes are best installed via the Legacy Update interface." -ForegroundColor Yellow
        # Example: Download-And-Install "https://link-to-visual-cpp-aio.exe" "Visual C++ AIO" "/ai /y"
    }
    "2" {
        # Example: Supermium for Win 7/XP
        # Download-And-Install "https://github.com/win32ss/supermium/releases/download/v122/supermium_122_32_setup.exe" "Supermium Browser" "/silent"
    }
    "3" {
        Download-And-Install "https://www.7-zip.org/a/7z2301-x64.exe" "7-Zip" "/S"
    }
    "0" { exit }
    default { Write-Host "That is not an option, little one." -ForegroundColor Yellow }
}

Write-Host ""
Pause
