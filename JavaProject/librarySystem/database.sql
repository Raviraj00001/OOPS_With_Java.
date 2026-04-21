CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    available_copies INT NOT NULL
);

INSERT INTO books (book_id, title, author, available_copies) VALUES
(101, 'Java Basics', 'James Gosling', 3),
(102, 'Clean Code', 'Robert Martin', 2),
(103, 'Effective Java', 'Joshua Bloch', 1);
