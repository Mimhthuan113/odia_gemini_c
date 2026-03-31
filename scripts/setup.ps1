# Setup script for GDMount
# Author: Antigravity (Architect)

$RCLONE_BIN = ".\bin\rclone.exe"
$CONFIG_PATH = ".\config\rclone.conf"

Write-Host "--- GDMount Setup ---" -ForegroundColor Cyan

# 1. Check WinFSP
Write-Host "1. Checking WinFSP (Windows File System Proxy)..."
if (!(Get-Command "mount.rclone" -ErrorAction SilentlyContinue) -and !(Test-Path "C:\Program Files (x86)\WinFsp\bin\launchctl.exe")) {
    Write-Host "   WinFSP not found. Installing via winget..." -ForegroundColor Yellow
    winget install WinFsp.WinFsp
} else {
    Write-Host "   WinFSP is already installed." -ForegroundColor Green
}

# 2. Configure Rclone
Write-Host "2. Configuring Google Drive remote..."
if (!(Test-Path $CONFIG_PATH)) {
    Write-Host "   Creating new config at $CONFIG_PATH"
    & $RCLONE_BIN --config $CONFIG_PATH config create gdrive drive scope drive
} else {
    Write-Host "   Config already exists." -ForegroundColor Green
}

Write-Host "`n--- Setup Complete ---" -ForegroundColor Cyan
Write-Host "You can now run .\scripts\mount.ps1 to start the drive."
