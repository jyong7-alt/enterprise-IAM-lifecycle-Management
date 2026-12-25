
# ==========================================================
# IAM SECURITY AND RISK ANALYSIS
# ==========================================================

Import-Module ActiveDirectory

$ReportPath = "C:\IAM-Portfolio\Stage4\Reports"

if (!(Test-Path $ReportPath)) {
    New-Item -Path $ReportPath -ItemType Directory -Force | Out-Null
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "       IAM SECURITY RISK ANALYSIS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Privileged groups to monitor
$PrivilegedGroups = @(
    "Domain Admins",
    "Enterprise Admins",
    "Schema Admins",
    "Administrators",
    "Group Policy Creator Owners"
)

# Retrieve all domain users
$Users = Get-ADUser -Filter * -Properties Enabled, Department, MemberOf

$RiskReport = foreach ($User in $Users) {

    $ActualGroups = @(
        foreach ($GroupDN in $User.MemberOf) {
            (Get-ADGroup -Identity $GroupDN).Name
        }
    )

    $RiskLevel = "LOW"
    $RiskFinding = "No risk identified by the configured checks"

    # Check for enabled accounts in privileged groups
    $UserPrivilegedGroups = @(
        $ActualGroups | Where-Object {
            $_ -in $PrivilegedGroups
        }
    )

    if ($User.Enabled -eq $true -and $UserPrivilegedGroups.Count -gt 0) {
        $RiskLevel = "HIGH"
        $RiskFinding = "Enabled account has privileged group membership"
    }

    # Check disabled accounts with security group memberships
    elseif ($User.Enabled -eq $false -and $ActualGroups.Count -gt 0) {
        $RiskLevel = "MEDIUM"
        $RiskFinding = "Disabled account retains direct group memberships"
    }

    # Check missing department information
    elseif ([string]::IsNullOrWhiteSpace($User.Department)) {
        $RiskLevel = "MEDIUM"
        $RiskFinding = "Department information is missing"
    }

    [PSCustomObject]@{
        Name                  = $User.Name
        Username              = $User.SamAccountName
        Department            = $User.Department
        Enabled               = $User.Enabled
        ActualGroups          = $ActualGroups -join "; "
        PrivilegedGroups      = $UserPrivilegedGroups -join "; "
        RiskLevel             = $RiskLevel
        RiskFinding           = $RiskFinding
    }
}

# Export security risk report
$ReportFile = "$ReportPath\IAM-Security-Risk-Analysis.csv"

$RiskReport |
    Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

# Display risk summary
Write-Host ""
Write-Host "IAM SECURITY RISK SUMMARY" -ForegroundColor Yellow

$RiskReport |
    Group-Object RiskLevel |
    Select-Object Name, Count |
    Format-Table -AutoSize

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Security risk analysis completed." -ForegroundColor Green
Write-Host "Report: $ReportFile"
Write-Host "========================================" -ForegroundColor Cyan
