
# Stage 4 - Lesson 2
# Active Directory Employee Offboarding Automation

Import-Module ActiveDirectory

# Log configuration
$LogPath = "C:\IAM-Portfolio\Stage4\Logs\Offboarding.log"

function Write-Log {
    param([string]$Message)

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogPath -Value "$Timestamp $Message"
}

try {
    Write-Host "=== EMPLOYEE OFFBOARDING ===" -ForegroundColor Cyan

    # Request departing employee username
    $SamAccountName = Read-Host "Enter employee username"

    # Find employee account
    $User = Get-ADUser -Identity $SamAccountName `
        -Properties Enabled -ErrorAction Stop

    Write-Host "Employee found: $($User.Name)"

    # Require confirmation
    $Confirmation = Read-Host "Type OFFBOARD to confirm"

    if ($Confirmation -ne "OFFBOARD") {
        Write-Host "Offboarding cancelled." -ForegroundColor Yellow
        return
    }

    # Disable account
    Disable-ADAccount -Identity $SamAccountName -ErrorAction Stop

    Write-Host "Employee account disabled."

    # Retrieve group memberships
    $Groups = Get-ADPrincipalGroupMembership -Identity $SamAccountName |
        Where-Object { $_.Name -ne "Domain Users" }

    # Remove employee from security groups
    foreach ($Group in $Groups) {
        Remove-ADGroupMember -Identity $Group.DistinguishedName `
            -Members $SamAccountName -Confirm:$false -ErrorAction Stop

        Write-Host "Removed from group: $($Group.Name)"
    }

    # Verify final account status
    $UpdatedUser = Get-ADUser -Identity $SamAccountName `
        -Properties Enabled

    if ($UpdatedUser.Enabled -eq $false) {
        Write-Host "OFFBOARDING COMPLETED SUCCESSFULLY" `
            -ForegroundColor Green

        Write-Log "SUCCESS: Disabled $SamAccountName and removed group memberships."
    }
    else {
        throw "Account is still enabled after offboarding."
    }
}
catch {
    Write-Host "OFFBOARDING FAILED: $($_.Exception.Message)" `
        -ForegroundColor Red

    Write-Log "FAILED: $($_.Exception.Message)"
}
