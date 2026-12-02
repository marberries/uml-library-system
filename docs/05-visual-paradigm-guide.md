# Visual Paradigm Online — Diagram Assembly Guide

## Diagram 1: Online Shopping — Use Case Diagram
- **Template:** UML Use Case Diagram
- **System Boundary:** Online Shopping System
- **Left Actor:** Web Customer -> View Items, Make Purchase, Client Register
- **Right Actors:** External Identity Provider, Credit Payment Service, PayPal
- **Dashed Arrows:** Make Purchase --<<include>>--> Checkout; Checkout --<<include>>--> Customer Authentication & Payment

## Diagram 2: Online Shopping — Domain Class Diagram
- **Template:** UML Class Diagram
- **Core Classes:** Customer, Account, WebUser, ShoppingCart, Order, LineItem, Product, Payment
- **Key Multiplicities:** Customer (1) -- (1) Account; Account (1) *-- (0..*) Order; Order (0..1) *-- (0..*) LineItem

## Diagram 3: Library Management System — Use Case Diagram
- **Template:** UML Use Case Diagram
- **System Boundary:** Library Management System
- **Actors:** Librarian (left), Member (right), System Admin (bottom-right)
- **Use Cases:** Manage Books, Manage Members, Issue Book, Return Book, Display Book Availability, Generate Overdue Report, Maintain Users & Backups

## Diagram 4: Library Management System — Class Diagram
- **Template:** UML Class Diagram
- **Classes:** Book, Member, Transaction
- **Associations:** Member (1) -- (0..*) Transaction; Book (1) -- (0..*) Transaction

## Diagram 5: Library Management System — ERD
- **Template:** Entity Relationship Diagram (Crow's Foot)
- **Tables:** MEMBER (1) -- (M) TRANSACTION (M) -- (1) BOOK
- **Keys:** member_id (PK), book_id (PK), transaction_id (PK), member_id (FK), book_id (FK)
