# Enterprise Active Directory Lab

This project is a hands-on Windows Server and Active Directory lab that simulates a small business IT environment. The lab includes user onboarding, bulk user creation, department security groups, shared folders, mapped drives, password policy, account lockout policy, offboarding, and troubleshooting documentation.

The goal of this project is to demonstrate practical IT support and system administration skills used in help desk, desktop support, and entry-level system administrator roles.

---

## Lab Environment

Host Machine - Windows 11 Pro 
Virtualization - Hyper-V 
Domain Controller - Windows Server 
Client Machine - Windows 11 domain-joined VM 
Directory Service - Active Directory Domain Services 
Policy Management - Group Policy Management 
File Sharing - SMB shared folders 
Automation - PowerShell 


## Project Goals

The main goals of this lab were to:

- Build a Windows domain environment
- Create and organize Active Directory users, groups, and OUs
- Simulate employee onboarding and offboarding
- Automate user creation with PowerShell and CSV files
- Configure department-based access control
- Deploy mapped drives with Group Policy
- Configure domain password and account lockout policies
- Validate user access from a Windows 11 client
- Document troubleshooting steps and configuration changes


---

Department Security Groups

Department-based security groups were created to manage access to shared resources.

Department	Security Group
HR	HR_Users
IT	IT_Users
Finance	Finance_Users
Sales	Sales_Users
Operations	Operations_Users

These groups were used to control access to department folders and mapped drives.
