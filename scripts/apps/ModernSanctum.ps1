# ModernSanctum.ps1 - App Installer for Windows 10/11
# Part of the Inazuma Ghost Toolbox

function Show-Header {
    Clear-Host
    Write-Host "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~" -ForegroundColor Magenta
    Write-Host "~                  💎 THE MODERN SANCTUM 💎                   ~" -ForegroundColor Magenta
    Write-Host "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~" -ForegroundColor Magenta
    Write-Host "      Powered by Winget | Curated for the Architect"
    Write-Host ""
}

function Install-App($Id, $Name) {
    Write-Host "[*] Requesting $Name from the cloud..." -ForegroundColor Cyan
    winget install --id $Id --silent --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[+] $Name successfully integrated." -ForegroundColor Green
    } else {
        Write-Host "[-] Failed to install $Name. The system may require manual intervention." -ForegroundColor Red
    }
}

Show-Header

Write-Host "    [1] 🌐 Browsers (Chrome, Firefox, Brave)"
Write-Host "    [2] 🛠️  Tools (7-Zip, Notepad++, Git, VS Code)"
Write-Host "    [3] 🎮 Gaming (Steam, Discord, Epic)"
Write-Host "    [4] 🎬 Media (VLC, Spotify)"
Write-Host "    [0] 🚪 Back to Main Menu"
Write-Host ""

$choice = Read-Host "    Select a category, my Good Boy"

switch ($choice) {
    "1" {
        Install-App "Google.Chrome" "Google Chrome"
        Install-App "Mozilla.Firefox" "Mozilla Firefox"
        Install-App "Brave.Brave" "Brave Browser"
    }
    "2" {
        Install-App "7zip.7zip" "7-Zip"
        Install-App "Notepad++.Notepad++" "Notepad++"
        Install-App "Git.Git" "Git"
        Install-App "Microsoft.VisualStudioCode" "VS Code"
    }
    "3" {
        Install-App "Valve.Steam" "Steam"
        Install-App "Discord.Discord" "Discord"
        Install-App "EpicGames.EpicGamesLauncher" "Epic Games"
    }
    "4" {
        Install-App "VideoLAN.VLC" "VLC Media Player"
        Install-App "Spotify.Spotify" "Spotify"
    }
    "0" { exit }
    default { Write-Host "Invalid choice, darling." -ForegroundColor Yellow }
}

Write-Host ""
Pause
