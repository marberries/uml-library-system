# Conclusion & References

## Conclusion
This report used system modelling to connect requirements with a reviewable design. The Online Shopping example showed how a use case diagram describes customer goals and external services, while a class diagram describes the concepts and relationships that support those goals. It also demonstrated that UML relationship direction matters: `<<include>>` and `<<extend>>` express different dependencies and should match the intended workflow.

The Library Management System applies the same distinction to book circulation. Its use case model identifies the Member, Librarian, and System Admin and the functions associated with them. Its class model represents `Book`, `Member`, and `Transaction`; the ERD maps those concepts to `BOOK`, `MEMBER`, and `LOAN_TRANSACTION`, connected through primary and foreign keys. The issue, due, and return dates support circulation tracking, while the availability attribute represents the current state of a book item.

The model also records assumptions that should be resolved before implementation. Each book record currently represents one lendable copy; availability must agree with active loans; status values and date rules need to be enforced; and removed books must not erase the history of previous loans. The diagrams do not specify a user interface, deployment, notifications, reservations, or fines. The result is therefore a design specification for a hypothetical system, not a completed application. It gives a basis for discussion and future implementation while showing where the design needs further detail.

## References
1. Object Management Group (OMG), *OMG Unified Modeling Language (OMG UML), Version 2.5.1*, 2017.
2. M. Fowler, *UML Distilled: A Brief Guide to the Standard Object Modeling Language*, 3rd ed. Addison-Wesley, 2004.
3. A. Silberschatz, H. F. Korth, and S. Sudarshan, *Database System Concepts*, 7th ed. McGraw-Hill, 2019.
4. UML Diagrams, *UML Examples*, https://www.uml-diagrams.org/index-examples.html.
