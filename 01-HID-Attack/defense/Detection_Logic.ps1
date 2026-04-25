# Detection Logic (PowerShell)
# This script checks for signs of HID style attacks (Educational Purpose)

Write-Host "Scanning for suspicious indicators..." -ForegroundColor Cyan

# Check for recent USB connections (Event ID 2003/2004 - requires logging enabled)
Write-Host "Checking recent USB device history..." -ForegroundColor Yellow
Get-WinEvent -LogName "Microsoft-Windows-DriverFrameworks-UserMode/Operational" -ErrorAction SilentlyContinue | Where-Object {.Id -eq 2003} | Select-Object -First 5 TimeCreated, Message

# Check for suspicious PowerShell processes (Running from unexpected parent)
Write-Host "Checking for suspicious PowerShell parent processes..." -ForegroundColor Yellow
Get-WinEvent -LogName "Microsoft-Windows-PowerShell/Operational" -ErrorAction SilentlyContinue | Where-Object {.Id -eq 4104} | Select-Object -First 5 TimeCreated, Message

Write-Host "Scan Complete." -ForegroundColor Green
