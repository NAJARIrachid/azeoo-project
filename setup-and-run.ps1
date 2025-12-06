Write-Host "========================================" -ForegroundColor Cyan
Write-Host "AZEOO Project Setup and Run" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 1: Setting up Flutter SDK..." -ForegroundColor Yellow
Set-Location azeoo_flutter_sdk
if (Test-Path .) {
    flutter pub get
    Write-Host "Creating Flutter module for Android..." -ForegroundColor Yellow
    flutter create --template module .
    Write-Host "✓ Flutter SDK setup complete" -ForegroundColor Green
} else {
    Write-Host "✗ Flutter SDK directory not found" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 2: Setting up React Native app..." -ForegroundColor Yellow
Set-Location ..\azeoo_rn_client
if (Test-Path .) {
    npm install
    Write-Host "✓ React Native setup complete" -ForegroundColor Green
} else {
    Write-Host "✗ React Native directory not found" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Make sure Android emulator is running OR device is connected" -ForegroundColor White
Write-Host "2. Run: npx react-native run-android" -ForegroundColor White
Write-Host ""
Write-Host "To run now, execute:" -ForegroundColor Yellow
Write-Host "  npx react-native run-android" -ForegroundColor Cyan
Write-Host ""



