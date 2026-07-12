# End-to-End User Onboarding Validation

This document validates the full onboarding process for a simulated Active Directory user. The goal is to confirm that the user can log into the domain, receive the correct department permissions, access the correct shared resources, and be blocked from unauthorized resources.

## Test Scenario

A new employee was onboarded into the IT department using the Active Directory lab environment.

**Test User:** acarter  
**Department:** IT  
**Security Group:** IT_Users  
**Expected Department Share:** \\DC01\IT  
**Expected Mapped Drive:** I:

============================================================================================================================================================================================================

## Validation Steps

### 1. Active Directory Account Verification

The user account was created in Active Directory and placed in the correct department OU.

**Expected Result:**  
The user account appears under the IT department OU.

**Evidence:**  
![User in AD OU](../screenshots/user-in-ad-ou.png)

============================================================================================================================================================================================================

## 2. Security Group Membership Verification

The user was added to the correct department security group.

### Expected Result

The user should be a member of the IT_Users security group.

### Verification Command

whoami /groups
Expected Output

The output should show the user as a member of:

IT_Users
Evidence

Result

============================================================================================================================================================================================================

3. Domain Login Verification

The user successfully logged into the Windows 11 client using a domain account.

Expected Result

The user should be able to log into the domain-joined Windows 11 client.

Verification Command
whoami
Expected Output Example
corp\acarter

Replace corp with your actual domain name.

Evidence

Result

============================================================================================================================================================================================================

4. Group Policy Verification

Group Policy was applied to the user after logging into the domain-joined Windows 11 client.

Expected Result

The department drive mapping GPO should appear in the applied Group Policy results.

Verification Command
gpresult /r
Expected Output

The applied Group Policy list should include the department drive mapping GPO.

Example:

Company - Department Drive Maps
Evidence

Result

============================================================================================================================================================================================================

5. Mapped Drive Verification

The correct department drive was automatically mapped through Group Policy.

Expected Result

The IT department user should receive the I: drive mapped to the IT department share.

Verification Command
net use
Expected Output Example
I:    \\DC01\IT
Evidence

Result

============================================================================================================================================================================================================

6. Authorized Share Access Test

The user was able to access the IT department shared folder.

Expected Result

The user should be able to open and view the contents of the IT department share because they are a member of the IT_Users security group.

Verification Command
dir I:

or:

dir \\DC01\IT
Expected Output

The directory listing should appear successfully without an access denied message.

Example:

Directory of I:\
Evidence

Result

============================================================================================================================================================================================================

7. Unauthorized Share Access Test

The user attempted to access another department’s shared folder.

Expected Result

The user should be denied access to the Finance department share because they are not a member of the Finance_Users security group.

Verification Command
dir \\DC01\Finance
Expected Output Example
Access is denied.
Evidence

Result

============================================================================================================================================================================================================
