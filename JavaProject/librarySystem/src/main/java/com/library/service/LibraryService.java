package com.library.service;

import com.library.books.Book;
import com.library.dao.BookDAO;
import com.library.exception.BookNotAvailableException;
import com.library.exception.BookNotFoundException;

import java.sql.SQLException;
import java.util.List;

public class LibraryService {
    private final BookDAO bookDAO = new BookDAO();

    public void addBook(Book book) throws SQLException {
        bookDAO.addBook(book);
    }

    public List<Book> viewBooks() throws SQLException {
        return bookDAO.getAllBooks();
    }

    public void issueBook(int bookId)
            throws SQLException, BookNotFoundException, BookNotAvailableException {
        Book book = bookDAO.findBookById(bookId);

        if (book == null) {
            throw new BookNotFoundException("Book ID " + bookId + " does not exist.");
        }

        if (book.getAvailableCopies() == 0) {
            throw new BookNotAvailableException("Book is not available for issue.");
        }

        bookDAO.updateAvailableCopies(bookId, book.getAvailableCopies() - 1);
    }

    public void returnBook(int bookId) throws SQLException, BookNotFoundException {
        Book book = bookDAO.findBookById(bookId);

        if (book == null) {
            throw new BookNotFoundException("Book ID " + bookId + " does not exist.");
        }

        bookDAO.updateAvailableCopies(bookId, book.getAvailableCopies() + 1);
    }
}
