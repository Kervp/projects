# Enterprise Active Directory Lab

<<<<<<< HEAD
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

=======
This project is a hands-on Windows Server and Active Directory lab that simulates a small business environment. The lab includes user onboarding, bulk user creation, department security groups, shared folders, mapped drives, password policy, account lockout policy, offboarding, and troubleshooting documentation.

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

# Department Security Groups

Department-based security groups were created to manage access to shared resources.

These groups were used to control access to department folders and mapped drives.

![](screenshots/sec_group.png)

---

# Shared Folders and Access Control

Department shared folders were created on the domain controller.

NTFS permissions were applied so users could only access the folders for their assigned department.

![](screenshots/drive.png)

The mapped drive policy used Group Policy Preferences and item-level targeting to assign the correct drive based on security group membership.

---

# Group Policy Configuration

Group Policy was used to apply settings across the domain.

Configured policies included:

Domain password policy:

![](screenshots/password.png)

Account lockout policy:

![](screenshots/lockout.png)

---

# Bulk Onboarding

Bulk onboarding was completed using a CSV file and a PowerShell master script.

The onboarding workflow included:

1. New user added to CSV
2. run [secgroupass.ps1](pscommands/secgroupadd.ps1) and [secgroupass.ps1](pscommands/useradd.ps1) in one master script

CSV:

![](screenshots/onboard.png)

# Bulk Offboarding

A bulk offboarding workflow was also created using PowerShell and CSV input.

![](screenshots/offboard.png)

# End-to-End User Validation

A test user was onboarded and validated from start to finish.

[documentation for end-to-end validation](documentation/ete_val.md)

>>>>>>> 10763332266630c087a35181c152a5ceee81770f