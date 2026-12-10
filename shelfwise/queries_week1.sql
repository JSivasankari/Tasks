-- ShelfWise Week 1 queries

-- Q1: Which books were published after the year 2000?
SELECT title, author, publication_year
FROM books
WHERE publication_year > 2000
ORDER BY publication_year;

-- Q2: What are the 5 oldest books in the library?
SELECT title, author, publication_year
FROM books
ORDER BY publication_year ASC
LIMIT 5;

-- Q3: Which books have a title starting with 'The'?
SELECT book_id, title, author
FROM books
WHERE title LIKE 'The %'
ORDER BY title;

-- Q4: Which members live in Bengaluru, sorted by name?
SELECT full_name, email, city
FROM members
WHERE city = 'Bengaluru'
ORDER BY full_name;

-- Q5: Which loans have not been returned yet?
SELECT loan_id, book_id, member_id, loan_date, due_date
FROM loans
WHERE return_date IS NULL
ORDER BY due_date;

-- Q6: Which loans were returned after their due date (late returns)?
SELECT loan_id, book_id, member_id, due_date, return_date
FROM loans
WHERE return_date > due_date
ORDER BY return_date DESC;

-- Q7: Who joined the library most recently (top 3 newest members)?
SELECT full_name, joined_date
FROM members
ORDER BY joined_date DESC
LIMIT 3;

-- Q8: Which members have an email address at example.com and a name containing 'an'?
SELECT full_name, email
FROM members
WHERE email LIKE '%@example.com' AND full_name LIKE '%an%'
ORDER BY full_name;

-- STRETCH: All Fantasy books sorted by publication year
SELECT title, author, publication_year
FROM books
WHERE genre = 'Fantasy'
ORDER BY publication_year;
