IAM Automation with PowerShell and Microsoft Graph

Overview
This project demonstrates practical Identity and Access Management (IAM) automation using PowerShell, Active Directory, and Microsoft Graph.

The objective is to automate common IAM tasks, reduce manual administration, and improve consistency in user account management.

Active Directory Employee Onboarding
Objective - Automate the creation and configuration of employee accounts in Active Directory using PowerShell.

Automation Tasks
- Create Active Directory user accounts.
- Configure employee information and department attributes.
- Enable user accounts.
- Assign employees to security groups.
- Require password changes at first logon.
- Verify account properties and group membership.
- Record execution results in log files.

Lab Environment

Component & Configuration 

Operating System - Windows Server 
Domain Controller - IAM-DC01 
Active Directory Domain - ad.dell.test 
User OU - DELL-USERS 
HR Security Group - GG-HR-USERS 
Automation Tool - PowerShell 

Test Employee

 Attribute / Value 

Employee Name - Alex Morgan 
Username - alex.morgan 
Department - HR 
Security Group - GG-HR-USERS 
Account Status - Enabled 

Verification Results

The onboarding process was tested successfully.

- Employee account created in Active Directory.
- Account enabled successfully.
- Department attribute verified as HR.
- HR security group membership verified.
- Execution history recorded in the onboarding log.

Project Structure

- Scripts – PowerShell automation scripts.
- Documents – Technical documentation.
- Evidence – Screenshots showing test results.
- Logs – Automation execution logs.

Skills Demonstrated
- Identity lifecycle management.
- Active Directory administration.
- PowerShell scripting and automation.
- Security group management.
- User account provisioning.
- Verification and troubleshooting.
- Logging and documentation.




