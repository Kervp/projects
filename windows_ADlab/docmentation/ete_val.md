# End-to-End User Onboarding Validation

This document validates the full onboarding process for a simulated Active Directory user. The goal is to confirm that the user can log into the domain, receive the correct department permissions, access the correct shared resources, and be blocked from unauthorized resources.

## Test Scenario

A new employee was onboarded into the IT department using the Active Directory lab environment.

**Test User:** acarter  
**Department:** IT  
**Security Group:** IT_Users  
**Expected Department Share:** \\DC01\IT  
**Expected Mapped Drive:** I:

## Validation Steps

### 1. Active Directory Account Verification

The user account was created in Active Directory and placed in the correct department OU.

**Expected Result:**  
The user account appears under the IT department OU.

**Evidence:**  
![User in AD OU](../screenshots/user-in-ad-ou.png)

---

### 2. Security Group Membership Verification

The user was added to the correct department security group.

**Expected Result:**  
The user is a member of the IT_Users security group.

**Verification Command:**

```cmd
whoami /groups

