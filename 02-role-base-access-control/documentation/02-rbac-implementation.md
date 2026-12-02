Role Based Access Control

Project Overview
This idea of the project to demonstrate Role Base Access Control with Window Server Active Directory and NTFS folder permission.
ensure employee can access only resources require for their department. 

Lab Environment
Operating System : Window Server
Server Name : IAM-DC-01
Domain : ad.dell.test
Technology: Active directory, PowerShell, SMB Shares, NTFS permission


Department Security Group
-GG-HR-Users
-GG-Finance-Users
-GG-IT-Admins

Folder structure
-C:\CompanyData/HR
-C:\CompanyData/Finance



Design access control
- GG-HR-User / modified HR folder / denied access to Finance
- GG-Finance-User / Denied to HR folder / Modified Finance folder
- GG-IT-Admin / Full Control to HR network / Full Control to finance network

Implementation
- create separate HR and finance folder
- configured SMB network shares
- Applied NTFS permission using icacls.
- removed inherited broad user permission
- configured department specific access.

  IAM concepts demonstrated
  -role base access control
  -least privilege
  -access separation
  -AD security group
  -NTFS permission
  -SMB share permission
  -Access verification


  Conclusion
  The lab succesfully demonstrated department based access control. HR and finance employees could access their own department
  but denied access to other network.

