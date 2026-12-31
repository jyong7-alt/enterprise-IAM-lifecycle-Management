# Entra ID IAM Compliance Reporting

## Project Overview
This project automates basic IAM compliance checks and group inventory reporting using Microsoft Graph PowerShell.

## Objectives
- Retrieve Entra ID user accounts.
- Identify disabled accounts.
- Detect missing Department information.
- Retrieve and inventory security groups.
- Generate CSV reports and a compliance summary.

## Technologies
- Microsoft Entra ID
- Microsoft Graph PowerShell SDK
- Windows PowerShell 5.1

## Audit Results
- Total users: 5
- Enabled users: 4
- Disabled users: 1
- Users requiring review: 5
- Total groups: 5

## Key Findings
- All five user accounts have missing Department information.
- Michael Wong's account is disabled.
- Five security groups were inventoried.
- All five groups are security-enabled and not mail-enabled.

## Project Files
- `EntraID-Compliance-Report.ps1` — compliance reporting script
- `EntraID-Compliance-Report.txt` — project documentation

## Security and Limitations
The script performs read-only auditing.

Real tenant CSV reports are retained locally and are not included in this repository.

The report does not evaluate sign-in activity, group membership appropriateness, or actual access permissions.
