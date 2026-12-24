#Requires -RunAsAdministrator

$Host.UI.RawUI.WindowTitle = "Windows Error Fix Tool"
Clear-Host

Write-Host "==========================================" -ForegroundColor Green
Write-Host "    WINDOWS ERROR FIX TOOL" 		-ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""

Write-Host "[1/6] Checking System Files..." -ForegroundColor Cyan
Start-Process sfc.exe -ArgumentList "/scannow" -Wait -NoNewWindow
Write-Host ""

Write-Host "[2/6] Repairing Windows Image..." -ForegroundColor Cyan
Start-Process DISM.exe -ArgumentList "/Online","/Cleanup-Image","/RestoreHealth" -Wait -NoNewWindow
Write-Host ""

Write-Host "[3/6] Scheduling Disk Error Check..." -ForegroundColor Cyan
cmd /c "echo Y|chkdsk C: /f /r"
Write-Host ""

Write-Host "[4/6] Flushing DNS Cache..." -ForegroundColor Cyan
ipconfig /flushdns
Write-Host ""

Write-Host "[5/6] Resetting Network..." -ForegroundColor Cyan
netsh winsock reset
Write-Host ""

Write-Host "[6/6] Cleaning Temporary Files and Windows Update Cache..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Deleting User Temp files..."
if (Test-Path $env:TEMP) {
    Get-ChildItem $env:TEMP -Force -ErrorAction SilentlyContinue |
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Deleting Windows Temp files..."
if (Test-Path "C:\Windows\Temp") {
    Get-ChildItem "C:\Windows\Temp" -Force -ErrorAction SilentlyContinue |
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Stopping Windows Update services..."
Stop-Service wuauserv -Force -ErrorAction SilentlyContinue
Stop-Service bits -Force -ErrorAction SilentlyContinue

Write-Host "Deleting Windows Update download cache..."
$WUCache = "C:\Windows\SoftwareDistribution\Download"
if (Test-Path $WUCache) {
    Get-ChildItem $WUCache -Force -ErrorAction SilentlyContinue |
        Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Restarting Windows Update services..."
Start-Service bits -ErrorAction SilentlyContinue
Start-Service wuauserv -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "===============================" -ForegroundColor Green
Write-Host "      Repairs Completed!" -ForegroundColor Green
Write-Host "      Restart Your Computer." -ForegroundColor Green
Write-Host "===============================" -ForegroundColor Green
Write-Host ""

Read-Host "Press Enter to exit"
