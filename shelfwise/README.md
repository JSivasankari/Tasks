# ShelfWise – Week 1: Library Database

A small SQLite library database with `books`, `members` and `loans` tables.

## Files
| File | Purpose |
|---|---|
| `schema.sql` | Drops and recreates the 3 tables (each has an `INTEGER PRIMARY KEY`) |
| `seed.sql` | Inserts 22 books, 12 members, 28 loans |
| `queries_week1.sql` | 8 queries (WHERE, ORDER BY, LIMIT, LIKE) + 1 stretch query |
| `shelfwise.db` | Ready-built database |

## Tables
- **books**(book_id, title, author, genre, publication_year, copies_total)
- **members**(member_id, full_name, email, city, joined_date)
- **loans**(loan_id, book_id → books, member_id → members, loan_date, due_date, return_date)

Dates are stored as `YYYY-MM-DD` text so they sort correctly. `return_date` is `NULL` while a book is still out.

## Rebuild from scratch
```bash
rm -f shelfwise.db
sqlite3 shelfwise.db < schema.sql
sqlite3 shelfwise.db < seed.sql
sqlite3 shelfwise.db < queries_week1.sql
```
Or in DB Browser for SQLite: create `shelfwise.db`, then Execute SQL → open `schema.sql` → run → open `seed.sql` → run → Write Changes.

## Stretch goal
The `genres` idea is built in as `books.genre`; the last query in `queries_week1.sql` lists all Fantasy books by publication year.
