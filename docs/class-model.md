# Class Model Notes
- User <|-- Member, Librarian
- Book (1) *-- (*) BookItem
- Member (1) -- (0..5) Loan
