# End-to-End User Onboarding Validation

<<<<<<< HEAD
This document validates the full onboarding process for a simulated Active Directory user. The goal is to confirm that the user can log into the domain, receive the correct department permissions, access the correct shared resources, and be blocked from unauthorized resources.

## Test Scenario

A new employee was onboarded into the IT department using the Active Directory lab environment.

**Test User:** acarter  
**Department:** IT  
**Security Group:** IT_Users  
**Expected Department Share:** \\DC01\IT  
**Expected Mapped Drive:** I:

---
1. Domain Login Verification

The user successfully logged into the Windows 11 client using a domain account.

Expected Result:
  
    The user should be able to log into the domain-joined Windows 11 client.

Verification Command:
  
    whoami
  

Evidence:

![screenshot](../screenshots/indomain.png)

---

3. Password Policy Applied

The Password Policy is applied to this user

Expected Result:
  
    The domain's password policy details effect this user.

Verification Command:
   
    net accounts

Evidence:

![screenshot](../screenshots/password.png)

---

2. Security Group Membership Verification

The user was added to the correct department security group.

Expected Result:
  
  The user should be a member of the IT_Users security group.

Verification Command:
  whoami /groups
  Expected Output

Evidence:

![screenshot](../screenshots/insecgroup.png)

---


3. Group Policy Verification

Group Policy was applied to the user after logging into the domain-joined Windows 11 client.

Expected Result:
  
    The department drive mapping GPO should appear in the applied Group Policy results.

Verification Command:
  
    gpresult /r

Evidence:

![screenshot](../screenshots/policy.png)
---

4. Mapped Drive Verification

The correct department drive was automatically mapped through Group Policy.

Expected Result :
  
    The IT department user should receive the I: drive mapped to the IT department share.

Verification Command:
  
    net use

Evidence:

![screenshot](../screenshots/drivemap.png)
---

5. Authorized Share Access Test

The user was able to access the IT department shared folder.

Expected Result:
  
    The user should be able to open and view the contents of the IT department share because they are a member of the IT_Users security group.

Verification Command:
  
    ddir: \\DC01\IT


Evidence:

![screenshot](../screenshots/accessfile.png)

---

6. Unauthorized Share Access Test

The user attempted to access another department’s shared folder.

Expected Result:
     
      The user should be denied access to the Finance department share because they are not a member of the Finance_Users security group.

Verification Command:
  
      dir \\DC01\Finance

Evidence:

![screenshot](../screenshots/denyaccess.png)

---

=======
This document validates the full onboarding process for a simulated Active Directory user. The goal is to confirm that the user can log into the domain, receive the correct department permissions, access the correct shared resources, and be blocked from unauthorized resources.

## Test Scenario

A new employee was onboarded into the IT department using the Active Directory lab environment.

**Test User:** acarter  
**Department:** IT  
**Security Group:** IT_Users  
**Expected Department Share:** \\DC01\IT  
**Expected Mapped Drive:** I:

---
# 1. Domain Login Verification

The user successfully logged into the Windows 11 client using a domain account.

Expected Result:
  
    The user should be able to log into the domain-joined Windows 11 client.

Verification Command:
  
    whoami
  

Evidence:

![screenshot](../screenshots/indomain.png)

---

# 2. Password Policy Applied

The Password Policy is applied to this user

Expected Result:
  
    The domain's password policy details effect this user.

Verification Command:
   
    net accounts

Evidence:

![screenshot](../screenshots/password.png)

---

# 3. Security Group Membership Verification

The user was added to the correct department security group.

Expected Result:
  
  The user should be a member of the IT_Users security group.

Verification Command:
  whoami /groups
  Expected Output

Evidence:

![screenshot](../screenshots/insecgroup.png)

---


# 4. Group Policy Verification

Group Policy was applied to the user after logging into the domain-joined Windows 11 client.

Expected Result:
  
    The department drive mapping GPO should appear in the applied Group Policy results.

Verification Command:
  
    gpresult /r

Evidence:

![screenshot](../screenshots/policy.png)
---

# 5. Mapped Drive Verification

The correct department drive was automatically mapped through Group Policy.

Expected Result :
  
    The IT department user should receive the I: drive mapped to the IT department share.

Verification Command:
  
    net use

Evidence:

![screenshot](../screenshots/drivemap.png)
---

# 6. Authorized Share Access Test

The user was able to access the IT department shared folder.

Expected Result:
  
    The user should be able to open and view the contents of the IT department share because they are a member of the IT_Users security group.

Verification Command:
  
    ddir: \\DC01\IT


Evidence:

![screenshot](../screenshots/accessfile.png)

---

# 7. Unauthorized Share Access Test

The user attempted to access another department’s shared folder.

Expected Result:
     
      The user should be denied access to the Finance department share because they are not a member of the Finance_Users security group.

Verification Command:
  
      dir \\DC01\Finance

Evidence:

![screenshot](../screenshots/denyaccess.png)

---

>>>>>>> 10763332266630c087a35181c152a5ceee81770f