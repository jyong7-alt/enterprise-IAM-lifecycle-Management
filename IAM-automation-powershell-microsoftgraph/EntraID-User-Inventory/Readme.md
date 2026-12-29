# Entra ID User Inventory and Reporting

## Overview
This project uses Microsoft Graph PowerShell to retrieve Microsoft Entra ID user information and generate an automated CSV inventory report.

## Objectives
- Retrieve Entra ID user accounts.
- Review account-enabled status.
- Identify Member and Guest account types.
- Review missing department attributes.
- Export inventory data into CSV format.

## Tools
- Microsoft Graph PowerShell SDK
- PowerShell 5.1
- Microsoft Entra ID

## Permissions
- User.Read.All
- Group.Read.All

## Files
- `EntraID-UserInventory.ps1` – automation script.
- `EntraID-UserInventory.txt` – project documentation.
- `sample-user-inventory.csv` – sanitised example report.

## Security
The script uses read-only Microsoft Graph operations. Actual tenant inventory data is excluded from this public repository to protect user information.

## Results
Five user accounts were successfully retrieved during the lab exercise. The inventory identified missing Department attributes for further review.
