$ErrorActionPreference = "Stop"

$ReportFolder = "C:\IAM-Portfolio\Stage5\Lesson4\Reports"
$ReportFile = Join-Path $ReportFolder "Entra-ID-Account-Status-Audit.csv"

if (!(Test-Path $ReportFolder)) {
    New-Item -ItemType Directory -Path $ReportFolder -Force |
        Out-Null
}

if (-not (Get-MgContext)) {
    Write-Host "Please connect to Microsoft Graph first." -ForegroundColor Yellow
    exit
}

Write-Host "Starting Entra ID Account Status Audit..." -ForegroundColor Cyan

$Users = Get-MgUser -All -Property `
    DisplayName,UserPrincipalName,AccountEnabled,UserType,Department

$Audit = foreach ($User in $Users) {

    if ($User.AccountEnabled -eq $false) {
        $Status = "DISABLED ACCOUNT"
        $Finding = "Review account status"
    }
    elseif ([string]::IsNullOrWhiteSpace($User.Department)) {
        $Status = "REVIEW REQUIRED"
        $Finding = "Department information missing"
    }
    else {
        $Status = "ENABLED ACCOUNT"
        $Finding = "No basic status issue detected"
    }

    [PSCustomObject]@{
        DisplayName       = $User.DisplayName
        UserPrincipalName = $User.UserPrincipalName
        AccountEnabled    = $User.AccountEnabled
        UserType          = $User.UserType
        Department        = $User.Department
        Status            = $Status
        Finding           = $Finding
    }
}

$Audit | Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Account Status Audit Completed!" -ForegroundColor Green
Write-Host "Total Accounts: $($Audit.Count)"
Write-Host "Enabled: $(($Audit | Where-Object AccountEnabled -eq $true).Count)"
Write-Host "Disabled: $(($Audit | Where-Object AccountEnabled -eq $false).Count)"
Write-Host "Report: $ReportFile"
