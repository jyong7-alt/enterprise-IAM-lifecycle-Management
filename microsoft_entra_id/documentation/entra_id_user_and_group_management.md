Microsoft Entra ID - User & Group management

Project Overview
This project demonstrates practical identity and access management with Microsoft Entra ID. The purpose of this practical
project is to equipped how cloud identities, security group and administrative roles are managed in a Microsoft Entra environment.

Lab Environment
Platform: Microsoft Entra Admin Centre
Directory: Microsoft Entra ID
User type: Member
Group type: security
Membership types: Assigned


User Management / security group
David lee - HR department / GG-HR-USERS
Sarah lim - finance department / GG-finance-USERS

Future improvement
-Explore multi-factor authentication (MFA)
-learn about conditional access and its licensing requirement
-explore user lifecycle management in microsoft entra ID
- study hybrid between AD and microsoft entra ID.

  

Microsoft MFA
Security Defaults provide baseline identity protection, including MFA requirements for administrative accounts.
Understood how Microsoft Entra Security Defaults provide baseline protection against account compromise and strengthen identity security.

- Security Defaults status: Enabled
- MFA protection: Provided through Security Defaults
- Configuration changed: No
- Evidence screenshot: 05-entra-security-defaults-enabled.png




Authentication Methods Policy Review
Reviewed Microsoft Entra authentication methods under Protection → Authentication methods → Policies.

Authentication Method 

Microsoft Authenticator - Enabled 
SMS - Disabled 
Temporary Access Pass - Enabled 

Temporary Access Pass Configuration
Target: All users
Purpose: Supports secure onboarding and registration of authentication methods.
No policy settings were changed during this review.

Learning Outcome
Understood how authentication method policies control the methods available for identity verification and how Temporary Access Pass can support employee onboarding.


12. User Authentication Registration Review

Reviewed the authentication methods information for both test users.

-David Lee Registered methods present
-Sarah Lim Registered methods present 

- Reviewed user-level authentication method information.
- Understood the difference between tenant authentication policies and individual user registration.
- Practised reviewing authentication configuration without changing user settings.

Microsoft Entra ID User Lifecycle Management

Joiner – Employee Onboarding
- Created a new cloud user: Michael Wong.
- Created the account as a Member user.
- Added the user to GG-HR-Users.

Mover – Department Transfer
- Removed Michael Wong from GG-HR-Users.
- Added Michael Wong to GG-Finance-Users.
- Verified the updated group memberships.

Leaver – Employee Offboarding
- Disabled Michael Wong's account.
- Removed the account from GG-Finance-Users.
- Requested revocation of the user's sign-in sessions.
- Verified that the account remained present but disabled.
- Verified that the account was no longer a member of either department group.


- Practised Joiner, Mover and Leaver processes.
- Applied group-based access management.
- Practised account disabling and session revocation.
- Verified access removal after employee departure.









