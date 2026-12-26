# UML System Modelling: Online Shopping and Library Management

## Project purpose

This repository contains the analysis and design materials for a Software Engineering coursework project. It studies an Online Shopping example and models a hypothetical Library Management System with UML and Entity-Relationship diagrams. The repository documents how the proposed systems should behave and how their main information is organised; it is not a finished application with a user interface.

## Coursework coverage

The report follows the project brief in three parts:

1. **Descriptive part** — explains why software modelling is used and how UML diagrams describe system behaviour and structure.
2. **Practical part I** — analyses an Online Shopping example with a use case diagram and a domain class diagram.
3. **Practical part II** — models a Library Management System, including stakeholders, requirements, use cases, domain classes, and a relational data model.

## Library system scope

The library model covers book and member records, book availability, lending and returns, and overdue reporting. A normal loan connects one member with one book item and stores its issue date, due date, return date, and status. The use case model includes a required availability check before a book is issued.

The current model treats each `BOOK` record as one individually lendable item. If the system must represent several physical copies of one title separately from the title itself, the data model should introduce a `BOOK_COPY` entity. The diagrams also leave user interface, deployment, notifications, reservations, and fines outside the coursework scope.

## Repository map

- [`report/`](report/) — report chapters, outline, checklist, and compiled draft.
- [`diagrams/`](diagrams/) — PlantUML sources and PNG exports for the main models.
- [`db/`](db/) — relational schema, sample data, queries, views, and integrity rules.
- [`docs/`](docs/) — requirements traceability, use case descriptions, modelling notes, and design constraints.
- [`scripts/`](scripts/) — report assembly and diagram/database validation helpers.

The five diagrams used in the report are the Online Shopping use case and class diagrams, plus the Library Management use case, class, and ER diagrams. Additional diagrams in `diagrams/` provide optional views of sequence, activity, state, component, deployment, and object behaviour.

## Local commands

From the repository root:

```bash
make validate
make build
make stats
```

`make validate` checks the SQL schema and PlantUML sources. `make build` combines the modular report chapters into `report/FULL_REPORT_DRAFT.md`. `make stats` prints repository statistics.

The compiled Markdown is a working report draft. Before coursework submission, insert the final diagrams, check the page count required by the instructor, and export the reviewed document to PDF.

## Main diagrams

### Online Shopping use case

![Online Shopping use case](diagrams/images/01-online-shopping-usecase.png)

### Online Shopping class model

![Online Shopping class model](diagrams/images/02-online-shopping-class.png)

### Library Management use case

![Library use case](diagrams/images/03-library-usecase.png)

### Library Management class model

![Library class model](diagrams/images/04-library-class.png)

### Library Management ER model

![Library ER model](diagrams/images/05-library-erd.png)
