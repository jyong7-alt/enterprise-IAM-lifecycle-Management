# Entra ID Group Membership Auditing

## Project Overview
This project demonstrates read-only Microsoft Entra ID group membership auditing using PowerShell and the Microsoft Graph PowerShell SDK.

## Objectives
- Retrieve Entra ID groups.
- Retrieve direct group memberships.
- Identify groups with no members.
- Export membership audit results to CSV.

## Tools and Technologies
- Microsoft Entra ID
- PowerShell
- Microsoft Graph PowerShell SDK
- Microsoft Graph `Group.Read.All` permission

## Project Files
- `EntraID-GroupMembership-Audit.ps1` — PowerShell audit script.
- `EntraID-Group-Membership-Audit.txt` — Project documentation.
- `sample-group-membership-audit.csv` — Sanitised example report.

## Sample Audit Summary
Five groups were audited:
- Two groups had members.
- Three groups had no direct members.

The sample report is illustrative and contains no real tenant identities.

## Security
The script performs read-only operations. It does not modify group membership, user accounts, or permissions.

Real tenant reports are excluded from this public repository to protect identity information.

## Limitations
The audit checks direct group membership only. It does not expand nested groups or evaluate application and resource-level permissions.
