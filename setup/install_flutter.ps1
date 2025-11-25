# Flutter Installation Script for Windows 11
# Run this script in PowerShell (Admin)

Write-Host "=== Flutter Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check if Flutter already exists
$flutterPath = "C:\flutter"
if (Test-Path $flutterPath) {
    Write-Host "Flutter folder already exists at $flutterPath" -ForegroundColor Yellow
    $overwrite = Read-Host "Do you want to overwrite? (Y/N)"
    if ($overwrite -ne "Y") {
        Write-Host "Installation cancelled." -ForegroundColor Red
        exit
    }
    Remove-Item -Path $flutterPath -Recurse -Force
}

# Step 2: Download Flutter SDK
Write-Host "Downloading Flutter SDK..." -ForegroundColor Green
$flutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.9-stable.zip"
$zipFile = "$env:TEMP\flutter_windows.zip"

try {
    Invoke-WebRequest -Uri $flutterUrl -OutFile $zipFile -UseBasicParsing
    Write-Host "Download completed!" -ForegroundColor Green
} catch {
    Write-Host "Download failed: $_" -ForegroundColor Red
    exit
}

# Step 3: Extract Flutter
Write-Host "Extracting Flutter to C:\flutter..." -ForegroundColor Green
Expand-Archive -Path $zipFile -DestinationPath "C:\" -Force
Write-Host "Extraction completed!" -ForegroundColor Green

# Step 4: Add to PATH
Write-Host "Adding Flutter to PATH..." -ForegroundColor Green
$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($currentPath -notlike "*C:\flutter\bin*") {
    [Environment]::SetEnvironmentVariable(
        "Path",
        "$currentPath;C:\flutter\bin",
        "User"
    )
    Write-Host "Flutter added to PATH!" -ForegroundColor Green
} else {
    Write-Host "Flutter already in PATH" -ForegroundColor Yellow
}

# Step 5: Clean up
Remove-Item -Path $zipFile -Force

# Step 6: Verify installation
Write-Host ""
Write-Host "=== Installation Complete! ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Please RESTART your terminal and run:" -ForegroundColor Yellow
Write-Host "  flutter doctor" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
