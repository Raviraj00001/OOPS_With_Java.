package com.library.main;

import com.library.books.Book;
import com.library.exception.BookNotAvailableException;
import com.library.exception.BookNotFoundException;
import com.library.service.LibraryService;

import java.sql.SQLException;
import java.util.List;

public class Main {
    public static void main(String[] args) {
        LibraryService libraryService = new LibraryService();

        try {
            System.out.println("Books from MySQL database:");
            displayBooks(libraryService.viewBooks());

            System.out.println("Issuing book with ID 101...");
            libraryService.issueBook(101);

            System.out.println("Returning book with ID 101...");
            libraryService.returnBook(101);

            displayBooks(libraryService.viewBooks());
        } catch (BookNotFoundException e) {
            System.out.println("Book error: " + e.getMessage());
        } catch (BookNotAvailableException e) {
            System.out.println("Availability error: " + e.getMessage());
        } catch (SQLException e) {
            System.out.println("Database error: " + e.getMessage());
        }
    }

    private static void displayBooks(List<Book> books) {
        for (Book book : books) {
            book.displayBook();
        }
    }
}
