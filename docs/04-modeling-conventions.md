# Modelling & Naming Conventions

## 1. UML Diagram Standards
- **Use Case Names:** Verb-noun phrases in Title Case (e.g., Issue Book, Return Book, Generate Overdue Report).
- **Actor Names:** Singular role nouns placed outside the system boundary rectangle (Librarian, Member, System Admin).
- **Class Names:** Singular PascalCase nouns (Book, Member, Transaction).
- **Attributes & Operations:** camelCase prefixed with visibility markers (- private, + public).

## 2. Relational ERD Standards
- **Table Names:** Uppercase singular/plural entities matching domain classes (MEMBER, BOOK, TRANSACTION).
- **Column Names:** snake_case identifiers (member_id, book_id, issue_date, due_date, return_date).
- **Constraints:** Explicit Primary Keys (PK), Foreign Keys (FK), and Unique Keys (UK) to enforce data integrity.
