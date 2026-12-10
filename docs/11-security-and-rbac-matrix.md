# Role-Based Access Control (RBAC) Matrix (NFR1)

| Actor / Role | Catalog (`BOOK`) | Borrowers (`MEMBER`) | Circulation (`LOAN_TRANSACTION`) | System Administration |
| :--- | :--- | :--- | :--- | :--- |
| **Librarian** | Create, Read, Update, Delete | Create, Read, Update | Issue, Return, Overdue Report | None |
| **Member** | Read (Availability Search) | Read Own Profile | Request Issue / Return, View Active Loans | None |
| **System Admin** | Read-Only Audit | Read-Only Audit | Read-Only Audit | User Accounts, Backups, DB Maintenance |
