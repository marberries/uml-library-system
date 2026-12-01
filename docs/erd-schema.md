# Entity-Relationship Notes
- MEMBERS (member_id PK, full_name, email, status)
- BOOKS (isbn PK, title, author, published_year)
- LOANS (loan_id PK, member_id FK, copy_id FK, due_date)
