
# Stage 4 - Lesson 3
# Active Directory Access Audit

Import-Module ActiveDirectory

# Report output folder
$ReportPath = "C:\IAM-Portfolio\Stage4\Evidence"

# Create report folder if missing
if (!(Test-Path $ReportPath)) {
    New-Item -Path $ReportPath -ItemType Directory -Force
}

Write-Host "======================================" -ForegroundColor Cyan
Write-Host " ACTIVE DIRECTORY ACCESS AUDIT"
Write-Host "======================================" -ForegroundColor Cyan

# Retrieve all domain users
$Users = Get-ADUser -Filter * -Properties `
    Enabled,Department,LastLogonDate,MemberOf

# Build user audit report
$UserReport = foreach ($User in $Users) {

    [PSCustomObject]@{
        Name           = $User.Name
        Username       = $User.SamAccountName
        Department     = $User.Department
        Enabled        = $User.Enabled
        LastLogonDate  = $User.LastLogonDate
        DistinguishedName = $User.DistinguishedName
        GroupCount     = @($User.MemberOf).Count
    }
}

# Export user audit report
$UserReport |
Export-Csv -Path "$ReportPath\AD-User-Audit.csv" `
    -NoTypeInformation -Encoding UTF8

# Display account summary
$TotalUsers = @($Users).Count
$EnabledUsers = @($Users | Where-Object Enabled).Count
$DisabledUsers = @($Users | Where-Object { -not $_.Enabled }).Count

Write-Host ""
Write-Host "AUDIT SUMMARY" -ForegroundColor Yellow
Write-Host "Total Users: $TotalUsers"
Write-Host "Enabled Users: $EnabledUsers"
Write-Host "Disabled Users: $DisabledUsers"

Write-Host ""
Write-Host "User audit report exported successfully." `
    -ForegroundColor Green

Write-Host "Report location: $ReportPath\AD-User-Audit.csv"
