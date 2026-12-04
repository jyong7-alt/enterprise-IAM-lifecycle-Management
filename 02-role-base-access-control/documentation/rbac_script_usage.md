
- Windows Server with Active Directory Domain Services.
- Domain: `ad.dell.test`.
- Required security groups:
  - `GG-HR-Users`
  - `GG-Finance-Users`
  - `GG-IT-Admins`
- Folders:
  - `C:\CompanyData\HR`
  - `C:\CompanyData\Finance`
- PowerShell running as Administrator.

## 3. Expected Permissions

| Group | HR | Finance |
|---|---|---|
| GG-HR-Users | Modify | No access |
| GG-Finance-Users | No access | Modify |
| GG-IT-Admins | Full Control | Full Control |
| SYSTEM | Full Control | Full Control |
| Administrators | Full Control | Full Control |

## 4. Execution

The script should be reviewed and tested in a lab environment before execution.

Run PowerShell as Administrator and execute:

```powershell
.\06-Configure-RBAC-Permissions.ps1
```

## 5. Verification

Use the following commands to inspect the resulting permissions:

```powershell
icacls "C:\CompanyData\HR"
icacls "C:\CompanyData\Finance"
```

Test access using separate HR and Finance employee accounts.

## 6. Security Considerations

- Use security groups rather than assigning permissions directly to individual employees.
- Apply least privilege.
- Preserve SYSTEM and Administrators access.
- Test permission changes before production deployment.
- Review access regularly.

**Note:** This script is part of a fictional educational lab and is not intended for direct production deployment.
