$ErrorActionPreference = "Stop"

# Define report location
$ReportFolder = "C:\IAM-Portfolio\Stage5\Reports"
$ReportFile = Join-Path $ReportFolder "Entra-ID-User-Inventory.csv"

# Create report folder if it does not exist
if (!(Test-Path $ReportFolder)) {
    New-Item -ItemType Directory -Path $ReportFolder -Force |
        Out-Null
}

Write-Host "Starting Entra ID User Inventory..." -ForegroundColor Cyan

# Check Microsoft Graph connection
$Context = Get-MgContext

if (-not $Context) {
    Write-Host "No Microsoft Graph connection found." -ForegroundColor Yellow
    Write-Host "Please connect to Microsoft Graph first."
    exit
}

# Retrieve Entra ID users
$Users = Get-MgUser -All -Property `
    DisplayName,UserPrincipalName,AccountEnabled,UserType,Department

# Select inventory fields
$Inventory = $Users | Select-Object `
    DisplayName,
    UserPrincipalName,
    AccountEnabled,
    UserType,
    Department

# Export inventory
$Inventory | Export-Csv `
    -Path $ReportFile `
    -NoTypeInformation `
    -Encoding UTF8

# Display results
Write-Host ""
Write-Host "Inventory completed successfully!" -ForegroundColor Green
Write-Host "Total accounts: $($Inventory.Count)"
Write-Host "Report saved to: $ReportFile"
