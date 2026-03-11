package com.library.service;

import com.library.books.Book;
import com.library.exception.BookNotAvailableException;
import com.library.exception.BookNotFoundException;
import java.io.*;

public class LibraryService {

    private static final String FILE_NAME = "books.txt";

    // Add Book
    public void addBook(Book b) {

        try (BufferedWriter bw = new BufferedWriter(new FileWriter(FILE_NAME, true))) {

            bw.write(b.getBookId() + "," + b.getTitle() + "," + b.getAuthor() + "," + b.getAvailableCopies());
            bw.newLine();

            System.out.println("Book added successfully.");

        } catch (IOException e) {
            System.out.println("Error writing file.");
        }
    }

    // View Books
    public void viewBooks() {

        try (BufferedReader br = new BufferedReader(new FileReader(FILE_NAME))) {

            String line;

            while ((line = br.readLine()) != null) {

                String[] data = line.split(",");

                System.out.println("Book ID: " + data[0]);
                System.out.println("Title: " + data[1]);
                System.out.println("Author: " + data[2]);
                System.out.println("Available Copies: " + data[3]);
                System.out.println("----------------------");
            }

        } catch (IOException e) {
            System.out.println("Error reading file.");
        }
    }

    // Issue Book
    public void issueBook(int bookId)
            throws BookNotFoundException, BookNotAvailableException {

        boolean found = false;

        try (BufferedReader br = new BufferedReader(new FileReader(FILE_NAME))) {

            String line;

            while ((line = br.readLine()) != null) {

                String[] data = line.split(",");

                int id = Integer.parseInt(data[0]);
                int copies = Integer.parseInt(data[3]);

                if (id == bookId) {

                    found = true;

                    if (copies == 0) {
                        throw new BookNotAvailableException("No copies available.");
                    }

                    System.out.println("Book issued successfully.");
                    return;
                }
            }

            if (!found) {
                throw new BookNotFoundException("Book ID not found.");
            }

        } catch (IOException e) {
            System.out.println("Error reading file.");
        }
    }

    // Return Book
    public void returnBook(int bookId) throws BookNotFoundException {

        boolean found = false;

        try (BufferedReader br = new BufferedReader(new FileReader(FILE_NAME))) {

            String line;

            while ((line = br.readLine()) != null) {

                String[] data = line.split(",");

                int id = Integer.parseInt(data[0]);

                if (id == bookId) {
                    found = true;
                    System.out.println("Book returned successfully.");
                    return;
                }
            }

            if (!found) {
                throw new BookNotFoundException("Book ID not found.");
            }

        } catch (IOException e) {
            System.out.println("Error reading file.");
        }
    }
}