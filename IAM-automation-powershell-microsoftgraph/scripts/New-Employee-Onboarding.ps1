
# ============================================================
# PROJECT: IAM Automation with PowerShell
# SCRIPT: 01-New-Employee-Onboarding.ps1
# PURPOSE: Automate new employee creation in Active Directory
# DOMAIN: ad.dell.test
# ============================================================

# Stop when an error occurs
$ErrorActionPreference = "Stop"

# Import Active Directory module
try {
    Import-Module ActiveDirectory -ErrorAction Stop
}
catch {
    Write-Host "ERROR: Active Directory module is unavailable." -ForegroundColor Red
    throw
}

# ------------------------------------------------------------
# 1. EMPLOYEE INFORMATION
# ------------------------------------------------------------

$FirstName = "Alex"
$LastName = "Morgan"
$SamAccountName = "alex.morgan"
$UserPrincipalName = "$SamAccountName@ad.dell.test"

# ------------------------------------------------------------
# 2. ACTIVE DIRECTORY CONFIGURATION
# ------------------------------------------------------------

$UserOU = "OU=DELL-USERS,DC=ad,DC=dell,DC=test"
$GroupName = "GG-HR-USERS"

# ------------------------------------------------------------
# 3. LOG CONFIGURATION
# ------------------------------------------------------------

$LogPath = "C:\IAM-Portfolio\Stage4\Logs\Onboarding.log"

# ------------------------------------------------------------
# 4. START ONBOARDING PROCESS
# ------------------------------------------------------------

try {

    Write-Host ""
    Write-Host "========================================"
    Write-Host " IAM EMPLOYEE ONBOARDING AUTOMATION"
    Write-Host "========================================"

    # Check if employee already exists
    $ExistingUser = Get-ADUser `
        -Filter "SamAccountName -eq '$SamAccountName'"

    if ($ExistingUser) {
        throw "Account $SamAccountName already exists. No changes made."
    }

    # Verify destination OU
    Get-ADOrganizationalUnit -Identity $UserOU | Out-Null

    # Verify security group
    Get-ADGroup -Identity $GroupName | Out-Null

    # Request initial password securely
    $InitialPassword = Read-Host `
        "Enter temporary password for Alex Morgan" `
        -AsSecureString

    # Prepare New-ADUser parameters
    $NewUserParameters = @{
        Name                  = "$FirstName $LastName"
        GivenName             = $FirstName
        Surname               = $LastName
        DisplayName           = "$FirstName $LastName"
        SamAccountName        = $SamAccountName
        UserPrincipalName     = $UserPrincipalName
        Path                  = $UserOU
        AccountPassword       = $InitialPassword
        Enabled               = $true
        ChangePasswordAtLogon = $true
	Department	      = "HR"
    }

    # Create the employee account
    Write-Host ""
    Write-Host "Creating employee account..." -ForegroundColor Cyan

    New-ADUser @NewUserParameters

    Write-Host "Employee account created." -ForegroundColor Green

    # Add employee to HR security group
    Write-Host "Adding employee to HR group..." -ForegroundColor Cyan

    Add-ADGroupMember `
        -Identity $GroupName `
        -Members $SamAccountName

    Write-Host "HR group membership assigned." -ForegroundColor Green

    # --------------------------------------------------------
    # 5. VERIFY ACCOUNT
    # --------------------------------------------------------

    $CreatedUser = Get-ADUser `
        -Identity $SamAccountName `
        -Properties Enabled, DistinguishedName, UserPrincipalName

    $GroupMembers = Get-ADGroupMember -Identity $GroupName

    $MembershipConfirmed = (
        $GroupMembers.SamAccountName -contains $SamAccountName
    )

    if (-not $CreatedUser.Enabled) {
        throw "Verification failed: account is not enabled."
    }

    if (-not $MembershipConfirmed) {
        throw "Verification failed: HR group membership not found."
    }

    # --------------------------------------------------------
    # 6. WRITE SUCCESS LOG
    # --------------------------------------------------------

    $LogEntry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') SUCCESS: Created $SamAccountName and added to $GroupName"

    Add-Content -Path $LogPath -Value $LogEntry

    # --------------------------------------------------------
    # 7. DISPLAY RESULTS
    # --------------------------------------------------------

    Write-Host ""
    Write-Host "========================================"
    Write-Host " ONBOARDING COMPLETED SUCCESSFULLY"
    Write-Host "========================================"

    Write-Host "Employee       : $($CreatedUser.Name)"
    Write-Host "Username       : $SamAccountName"
    Write-Host "Enabled        : $($CreatedUser.Enabled)"
    Write-Host "Department     : HR"
    Write-Host "Security Group : $GroupName"
    Write-Host "Password Reset : Required at next logon"
    Write-Host ""
}
catch {

    $ErrorMessage = $_.Exception.Message

    Write-Host ""
    Write-Host "========================================"
    Write-Host " ONBOARDING FAILED"
    Write-Host "========================================"

    Write-Host $ErrorMessage -ForegroundColor Red

    $LogEntry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') FAILED: $ErrorMessage"

    Add-Content -Path $LogPath -Value $LogEntry

    throw
}
