# Mount script for GDMount
# Author: Antigravity (Architect)

$RCLONE_BIN = ".\bin\rclone.exe"
$CONFIG_PATH = ".\config\rclone.conf"
$DRIVE_LETTER = "Z:"  # Can be changed by user
$CACHE_DIR = ".\temp_cache"

Write-Host "--- GDMount Starting ---" -ForegroundColor Green

# Ensure cache dir exists
if (!(Test-Path $CACHE_DIR)) { New-Item -ItemType Directory $CACHE_DIR }

Write-Host "3. Mounting Google Drive to $DRIVE_LETTER..."
& $RCLONE_BIN mount gdrive: $DRIVE_LETTER `
    --config $CONFIG_PATH `
    --vfs-cache-mode full `
    --vfs-cache-max-age 24h `
    --vfs-cache-max-size 50G `
    --vfs-read-chunk-size 128M `
    --dir-cache-time 1h `
    --cache-dir $CACHE_DIR `
    --volname "GeminiCloud" `
    --links
