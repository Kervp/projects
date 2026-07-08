| Date | Change Type | Object/User | Change Made | Reason |
-------------------------------------------------------------
| 2026-03-08 | OU Creation | Company OU | Created department-based OU structure for Users, Computers, Groups, and Disabled Users | Simulate enterprise AD organization |

| 2026-03-08 | OU Creation | Company > Users | Created HR, IT, Finance, Sales, and Operations OUs | Organize users by department |

| 2026-03-08 | Group Creation | Department Groups | Created HR_Users, IT_Users, Finance_Users, Sales_Users, and Operations_Users | Manage access by department |

| 2026-06-08 | Bulk User Creation | Multiple Users | Created users from CSV using PowerShell | Simulate bulk onboarding workflow |

| 2026-06-08 | Group Membership | Department Users | Added users to department security groups based on CSV department field | Apply role-based access control |

| 2026-06-08 | File Share Creation | C:\CompanyShares | Created department folders for HR, IT, Finance, Sales, and Operations | Simulate department shared drives |

| 2026-06-08 | Permissions | Department Shares | Applied NTFS permissions using department security groups | Restrict access by department |

| 2026-06-08 | Group Policy | Department Drive Maps | Created GPO to map department drives using item-level targeting | Automatically assign correct shared drive |

| 2026-06-08 | Password Policy | Default Domain Policy | Configured password complexity, minimum length, history, and max age | Improve domain account security |

| 2026-06-08 | Account Lockout Policy | Default Domain Policy | Configured lockout threshold, duration, and reset counter | Simulate real help desk lockout troubleshooting |

| 2026-07-08 | Offboarding | Test Users | Disabled accounts, reset passwords, removed groups, and moved users to Disabled Users OU | Simulate employee offboarding |
