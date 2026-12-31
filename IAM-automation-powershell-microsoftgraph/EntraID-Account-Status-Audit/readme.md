# Entra ID Account Status Audit

## Project Overview
This project uses Microsoft Graph PowerShell to audit Microsoft Entra ID user account status.

## Objectives
- Retrieve Entra ID user accounts.
- Identify enabled and disabled accounts.
- Detect missing Department information.
- Export audit findings to CSV.

## Technologies
- Microsoft Entra ID
- Microsoft Graph PowerShell SDK
- Windows PowerShell 5.1

## Audit Results
- Total accounts: 5
- Enabled accounts: 4
- Disabled accounts: 1
- Accounts requiring review: 4

## Key Findings
- Four enabled accounts have missing Department information.
- One disabled account requires administrative review.
- The script performs read-only auditing.

## Permissions and Limitations
The audit uses Microsoft Graph delegated read permissions.

Sign-in activity was not included because the `AuditLog.Read.All` permission was not granted.

## Project Files
- `EntraID-Account-Status-Audit.ps1` — audit script
- `EntraID-Account-Audit.txt` — project documentation

The generated CSV is retained locally because it contains real tenant account information.

## Security Note
No user accounts or directory settings are modified by this script.


