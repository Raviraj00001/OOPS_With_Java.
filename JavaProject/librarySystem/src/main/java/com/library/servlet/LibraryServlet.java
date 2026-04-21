package com.library.servlet;

import com.library.books.Book;
import com.library.exception.BookNotAvailableException;
import com.library.exception.BookNotFoundException;
import com.library.service.LibraryService;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class LibraryServlet extends HttpServlet {
    private final LibraryService libraryService = new LibraryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadBooksAndForward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {
                addBook(request);
                request.setAttribute("message", "Book added successfully.");
            } else if ("issue".equals(action)) {
                int bookId = Integer.parseInt(request.getParameter("bookId"));
                libraryService.issueBook(bookId);
                request.setAttribute("message", "Book issued successfully.");
            } else if ("return".equals(action)) {
                int bookId = Integer.parseInt(request.getParameter("bookId"));
                libraryService.returnBook(bookId);
                request.setAttribute("message", "Book returned successfully.");
            }
        } catch (BookNotFoundException e) {
            request.setAttribute("error", e.getMessage());
        } catch (BookNotAvailableException e) {
            request.setAttribute("error", e.getMessage());
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Please enter valid number values.");
        }

        loadBooksAndForward(request, response);
    }

    private void addBook(HttpServletRequest request) throws SQLException {
        int bookId = Integer.parseInt(request.getParameter("bookId"));
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        int availableCopies = Integer.parseInt(request.getParameter("availableCopies"));

        Book book = new Book(bookId, title, author, availableCopies);
        libraryService.addBook(book);
    }

    private void loadBooksAndForward(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("books", libraryService.viewBooks());
        } catch (SQLException e) {
            request.setAttribute("error", "Database error: " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/views/library.jsp").forward(request, response);
    }
}
