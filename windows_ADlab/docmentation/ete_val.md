## Test User

| Field | Value |
|---|---|
| Test User | acarter |
| Department | IT |
| AD Group | IT_Users |
| Department Share | \\\\DC01\\IT |
| Mapped Drive | I: |

---

## Validation Checklist

| Step | Test | Expected Result | Result |
|---|---|---|---|
| 1 | User account exists in Active Directory | User appears in correct department OU | Pass |
| 2 | User is added to correct security group | User is member of IT_Users | Pass |
| 3 | User logs into Windows 11 client | Login succeeds with domain account | Pass |
| 4 | Group membership is applied | `whoami /groups` shows IT_Users | Pass |
| 5 | Group Policy applies | Department drive map GPO appears in `gpresult /r` | Pass |
| 6 | Mapped drive appears | I: drive maps to \\\\DC01\\IT | Pass |
| 7 | User can access department share | User can open I: drive | Pass |
| 8 | User is blocked from other department share | Access to \\\\DC01\\Finance is denied | Pass |
| 9 | Password policy applies | User must follow domain password rules | Pass |
| 10 | Account lockout works | Account locks after failed login attempts | Pass |
