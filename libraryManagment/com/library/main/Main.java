package com.library.main;

import com.library.books.Book;
import com.library.exception.*;
import com.library.service.LibraryService;
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);
        LibraryService service = new LibraryService();

        try {

            System.out.println("Enter Book ID:");
            int id = sc.nextInt();
            sc.nextLine();

            System.out.println("Enter Title:");
            String title = sc.nextLine();

            System.out.println("Enter Author:");
            String author = sc.nextLine();

            System.out.println("Enter Available Copies:");
            int copies = sc.nextInt();

            Book b = new Book(id, title, author, copies);

            service.addBook(b);

            System.out.println("\nAll Books:");
            service.viewBooks();

            System.out.println("\nEnter Book ID to issue:");
            int issueId = sc.nextInt();

            service.issueBook(issueId);

            System.out.println("\nEnter Book ID to return:");
            int returnId = sc.nextInt();

            service.returnBook(returnId);

        }
        catch(BookNotFoundException | BookNotAvailableException e){
            System.out.println(e.getMessage());
        }
        catch(Exception e){
            System.out.println("Unexpected Error");
        }

        sc.close();
    }
}