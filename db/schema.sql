-- Library Management System (Task 5) - Relational DDL Schema
-- Normalized to 3NF from the Domain Class Diagram

CREATE TABLE MEMBER (
    member_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(30),
    registration_date DATE NOT NULL
);

CREATE TABLE BOOK (
    book_id VARCHAR(20) PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(120) NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    is_available BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE LOAN_TRANSACTION (
    transaction_id VARCHAR(20) PRIMARY KEY,
    member_id VARCHAR(20) NOT NULL,
    book_id VARCHAR(20) NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id),
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id)
);

CREATE INDEX idx_loan_member ON LOAN_TRANSACTION(member_id);
CREATE INDEX idx_loan_book ON LOAN_TRANSACTION(book_id);
