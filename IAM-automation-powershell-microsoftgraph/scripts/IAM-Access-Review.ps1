
# ==========================================================
# Automated IAM Access Review and Compliance Reporting
# ==========================================================

Import-Module ActiveDirectory

$ReportPath = "C:\IAM-Portfolio\Stage4\Reports"

# Create Reports folder if it does not exist
if (!(Test-Path $ReportPath)) {
    New-Item -Path $ReportPath -ItemType Directory -Force | Out-Null
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "       IAM ACCESS REVIEW" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Define department-to-group access requirements
$AccessRules = @{
    "HR"      = "GG-HR-USERS"
    "Finance" = "GG-FINANCE-USERS"
}

# Retrieve all Active Directory users
$Users = Get-ADUser -Filter * -Properties Enabled, Department, MemberOf

# Review each account
$AccessReview = foreach ($User in $Users) {

    $Department = $User.Department
    $ExpectedGroup = $AccessRules[$Department]

    # Retrieve direct group memberships
    $ActualGroups = @(
        foreach ($GroupDN in $User.MemberOf) {
            (Get-ADGroup -Identity $GroupDN).Name
        }
    )

    $AccessStatus = "REVIEW REQUIRED"
    $Finding = "Department or access assignment needs review"

    # Identify built-in Administrator separately
    if ($User.SamAccountName -eq "Administrator") {
        $AccessStatus = "PRIVILEGED ACCOUNT - SEPARATE REVIEW"
        $Finding = "Built-in administrative account; requires separate privileged access review"
    }
    elseif ($User.Enabled -eq $false) {
        $AccessStatus = "DISABLED ACCOUNT"
        $Finding = "Account is disabled"
    }
    elseif ($ExpectedGroup) {
        if ($ActualGroups -contains $ExpectedGroup) {
            $AccessStatus = "COMPLIANT"
            $Finding = "Expected department group membership found"
        }
        else {
            $AccessStatus = "NON-COMPLIANT"
            $Finding = "Expected department group membership missing"
        }
    }
    elseif ([string]::IsNullOrWhiteSpace($Department)) {
        $AccessStatus = "REVIEW REQUIRED"
        $Finding = "Department information is missing"
    }

    [PSCustomObject]@{
        Name          = $User.Name
        Username      = $User.SamAccountName
        Department    = $Department
        Enabled       = $User.Enabled
        ExpectedGroup = $ExpectedGroup
        ActualGroups  = $ActualGroups -join "; "
        AccessStatus  = $AccessStatus
        Finding       = $Finding
    }
}

# Export access review report
$AccessReview |
    Export-Csv -Path "$ReportPath\IAM-Access-Review.csv" `
    -NoTypeInformation -Encoding UTF8

# Display review summary
Write-Host ""
Write-Host "ACCESS REVIEW SUMMARY" -ForegroundColor Yellow

$AccessReview |
    Group-Object AccessStatus |
    Select-Object Name, Count |
    Format-Table -AutoSize

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Access review report generated." -ForegroundColor Green
Write-Host "Report: $ReportPath\IAM-Access-Review.csv"
Write-Host "========================================" -ForegroundColor Cyan
