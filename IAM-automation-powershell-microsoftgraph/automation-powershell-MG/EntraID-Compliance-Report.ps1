
# ============================================================
# Script: 05-Entra-ID-IAM-Compliance-Report.ps1
# Project: IAM Portfolio - Stage 5, Lesson 5
# Purpose: Automated Entra ID IAM Compliance Reporting
# Access: Read-only
# ============================================================

$ErrorActionPreference = "Stop"

$BasePath = "C:\IAM-Portfolio\Stage5\Lesson5"
$ReportFolder = Join-Path $BasePath "Reports"

$UserReport = Join-Path $ReportFolder "Entra-ID-User-Compliance.csv"
$GroupReport = Join-Path $ReportFolder "Entra-ID-Group-Inventory.csv"
$SummaryReport = Join-Path $ReportFolder "Entra-ID-Compliance-Summary.txt"

if (-not (Get-MgContext)) {
    Write-Host "Connect to Microsoft Graph first." -ForegroundColor Yellow
    exit
}

$Scopes = (Get-MgContext).Scopes

if ("User.Read.All" -notin $Scopes -or
    "Group.Read.All" -notin $Scopes) {
    Write-Host "Required Graph permissions are missing." -ForegroundColor Red
    exit
}

Write-Host "Starting Entra ID IAM Compliance Report..." -ForegroundColor Cyan

# 1. Retrieve users
$Users = Get-MgUser -All -Property `
    DisplayName,UserPrincipalName,AccountEnabled,UserType,Department

# 2. Analyse user compliance
$UserAudit = foreach ($User in $Users) {

    $Findings = @()

    if ($User.AccountEnabled -eq $false) {
        $Findings += "Disabled account - review required"
    }

    if ([string]::IsNullOrWhiteSpace($User.Department)) {
        $Findings += "Department information missing"
    }

    if ($Findings.Count -eq 0) {
        $Status = "NO BASIC ISSUES DETECTED"
        $FindingText = "No basic issues detected"
    }
    else {
        $Status = "REVIEW REQUIRED"
        $FindingText = $Findings -join "; "
    }

    [PSCustomObject]@{
        DisplayName       = $User.DisplayName
        UserPrincipalName = $User.UserPrincipalName
        AccountEnabled    = $User.AccountEnabled
        UserType          = $User.UserType
        Department        = $User.Department
        ComplianceStatus  = $Status
        Findings          = $FindingText
    }
}

# 3. Retrieve groups
$Groups = Get-MgGroup -All -Property `
    DisplayName,Description,GroupTypes,SecurityEnabled,MailEnabled

# 4. Create group inventory
$GroupAudit = foreach ($Group in $Groups) {

    [PSCustomObject]@{
        GroupName      = $Group.DisplayName
        Description    = $Group.Description
        GroupTypes     = $Group.GroupTypes -join "; "
        SecurityEnabled = $Group.SecurityEnabled
        MailEnabled    = $Group.MailEnabled
    }
}

# 5. Export reports
$UserAudit | Export-Csv -Path $UserReport -NoTypeInformation -Encoding UTF8
$GroupAudit | Export-Csv -Path $GroupReport -NoTypeInformation -Encoding UTF8

# 6. Generate summary
$TotalUsers = $UserAudit.Count
$EnabledUsers = @($UserAudit | Where-Object AccountEnabled -eq $true).Count
$DisabledUsers = @($UserAudit | Where-Object AccountEnabled -eq $false).Count
$ReviewUsers = @($UserAudit | Where-Object ComplianceStatus -eq "REVIEW REQUIRED").Count
$TotalGroups = $GroupAudit.Count

$Summary = @"
ENTRA ID IAM COMPLIANCE REPORT
================================

Report date: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

USER ACCOUNT SUMMARY
Total users: $TotalUsers
Enabled users: $EnabledUsers
Disabled users: $DisabledUsers
Users requiring review: $ReviewUsers

GROUP INVENTORY SUMMARY
Total groups: $TotalGroups

COMPLIANCE CHECKS
- Disabled accounts identified.
- Missing Department information identified.
- Group inventory collected.

LIMITATIONS
This report performs basic read-only checks.
It does not verify sign-in activity, access certification,
group ownership, or whether group permissions are appropriate.

No accounts or groups were modified.
"@

$Summary | Set-Content -Path $SummaryReport -Encoding UTF8

Write-Host ""
Write-Host "IAM Compliance Report Completed!" -ForegroundColor Green
Write-Host "Total users: $TotalUsers"
Write-Host "Enabled users: $EnabledUsers"
Write-Host "Disabled users: $DisabledUsers"
Write-Host "Users requiring review: $ReviewUsers"
Write-Host "Total groups: $TotalGroups"
Write-Host ""
Write-Host "Reports saved in: $ReportFolder"
