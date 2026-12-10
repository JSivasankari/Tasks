-- ShelfWise Week 1 schema
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS books;

CREATE TABLE books (
    book_id          INTEGER PRIMARY KEY,
    title            TEXT    NOT NULL,
    author           TEXT    NOT NULL,
    genre            TEXT    NOT NULL,
    publication_year INTEGER,
    copies_total     INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE members (
    member_id   INTEGER PRIMARY KEY,
    full_name   TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE,
    city        TEXT,
    joined_date TEXT NOT NULL  -- YYYY-MM-DD
);

CREATE TABLE loans (
    loan_id     INTEGER PRIMARY KEY,
    book_id     INTEGER NOT NULL,
    member_id   INTEGER NOT NULL,
    loan_date   TEXT NOT NULL,  -- YYYY-MM-DD
    due_date    TEXT NOT NULL,  -- YYYY-MM-DD
    return_date TEXT,           -- NULL = not yet returned
    FOREIGN KEY (book_id)   REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);
