<%@ page import="java.util.List" %>
<%@ page import="com.library.books.Book" %>
<!DOCTYPE html>
<html>
<head>
    <title>Library Management System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            color: #1f2328;
            background: #eef1f4;
        }

        .topbar {
            min-height: 260px;
            padding: 28px;
            color: #ffffff;
            background:
                    linear-gradient(90deg, rgba(16, 24, 32, 0.88), rgba(16, 24, 32, 0.42)),
                    url("https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1600&q=80");
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: flex-end;
        }

        .topbar-content {
            width: min(1120px, 100%);
            margin: 0 auto;
        }

        .eyebrow {
            margin: 0 0 10px;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0;
            text-transform: uppercase;
            color: #99eadc;
        }

        h1 {
            margin: 0;
            font-size: 42px;
            line-height: 1.15;
        }

        .page {
            width: min(1120px, calc(100% - 32px));
            margin: -36px auto 40px;
        }

        .notice {
            margin: 0 0 18px;
            padding: 14px 16px;
            border-radius: 8px;
            font-weight: 700;
            background: #ffffff;
            border-left: 5px solid #168a76;
            box-shadow: 0 12px 28px rgba(31, 35, 40, 0.08);
        }

        .notice.error {
            border-left-color: #c43d4b;
            color: #8f1f2b;
        }

        .notice.success {
            color: #126b5d;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px;
            margin-bottom: 18px;
        }

        .stat {
            min-height: 112px;
            padding: 18px;
            border-radius: 8px;
            background: #ffffff;
            border: 1px solid #d9dee4;
            box-shadow: 0 12px 28px rgba(31, 35, 40, 0.08);
        }

        .stat span {
            display: block;
            color: #59636e;
            font-size: 14px;
            font-weight: 700;
        }

        .stat strong {
            display: block;
            margin-top: 8px;
            font-size: 34px;
            line-height: 1;
        }

        .actions {
            display: grid;
            grid-template-columns: 1.45fr 1fr;
            gap: 18px;
            align-items: start;
            margin-bottom: 18px;
        }

        .panel {
            padding: 20px;
            border-radius: 8px;
            background: #ffffff;
            border: 1px solid #d9dee4;
            box-shadow: 0 12px 28px rgba(31, 35, 40, 0.08);
        }

        h2 {
            margin: 0 0 16px;
            font-size: 22px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 12px;
        }

        .quick-actions {
            display: grid;
            gap: 14px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            color: #4a535d;
            font-size: 13px;
            font-weight: 700;
        }

        input {
            width: 100%;
            min-height: 42px;
            padding: 10px 12px;
            border: 1px solid #c8d0d8;
            border-radius: 8px;
            color: #1f2328;
            background: #fbfcfd;
            font-size: 15px;
        }

        input:focus {
            outline: 3px solid rgba(22, 138, 118, 0.18);
            border-color: #168a76;
        }

        button {
            min-height: 42px;
            padding: 10px 16px;
            border: 0;
            border-radius: 8px;
            color: #ffffff;
            background: #168a76;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
        }

        button:hover {
            background: #106f60;
        }

        .button-row {
            margin-top: 14px;
        }

        .return-button {
            background: #c25f18;
        }

        .return-button:hover {
            background: #9f4d12;
        }

        .table-wrap {
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid #d9dee4;
            background: #ffffff;
            box-shadow: 0 12px 28px rgba(31, 35, 40, 0.08);
        }

        table {
            width: 100%;
            min-width: 720px;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            border-bottom: 1px solid #e2e6ea;
            text-align: left;
            vertical-align: middle;
        }

        th {
            color: #4a535d;
            background: #f7f9fb;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0;
        }

        tr:last-child td {
            border-bottom: 0;
        }

        .book-title {
            font-weight: 700;
        }

        .badge {
            display: inline-flex;
            min-width: 88px;
            min-height: 30px;
            align-items: center;
            justify-content: center;
            padding: 6px 10px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            background: #dff6f1;
            color: #126b5d;
        }

        .badge.empty {
            background: #ffe5e8;
            color: #8f1f2b;
        }

        .empty-row {
            padding: 28px;
            text-align: center;
            color: #59636e;
            font-weight: 700;
        }

        @media (max-width: 820px) {
            .topbar {
                min-height: 220px;
                padding: 22px 16px;
            }

            h1 {
                font-size: 32px;
            }

            .page {
                width: calc(100% - 24px);
            }

            .stats,
            .actions,
            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<%
    List<Book> books = (List<Book>) request.getAttribute("books");
    int totalBooks = 0;
    int totalCopies = 0;
    int unavailableBooks = 0;

    if (books != null) {
        totalBooks = books.size();
        for (Book book : books) {
            totalCopies = totalCopies + book.getAvailableCopies();
            if (book.getAvailableCopies() == 0) {
                unavailableBooks++;
            }
        }
    }
%>

<header class="topbar">
    <div class="topbar-content">
        <p class="eyebrow">Library Desk</p>
        <h1>Library Management System</h1>
    </div>
</header>

<main class="page">
    <%
        String message = (String) request.getAttribute("message");
        String error = (String) request.getAttribute("error");

        if (message != null) {
    %>
    <p class="notice success"><%= message %></p>
    <%
        }

        if (error != null) {
    %>
    <p class="notice error"><%= error %></p>
    <%
        }
    %>

    <section class="stats">
        <div class="stat">
            <span>Total Books</span>
            <strong><%= totalBooks %></strong>
        </div>
        <div class="stat">
            <span>Available Copies</span>
            <strong><%= totalCopies %></strong>
        </div>
        <div class="stat">
            <span>Out of Stock</span>
            <strong><%= unavailableBooks %></strong>
        </div>
    </section>

    <section class="actions">
        <div class="panel">
            <h2>Add Book</h2>
            <form action="library" method="post">
                <input type="hidden" name="action" value="add">
                <div class="form-grid">
                    <div>
                        <label for="addBookId">Book ID</label>
                        <input id="addBookId" type="number" name="bookId" required>
                    </div>
                    <div>
                        <label for="title">Title</label>
                        <input id="title" type="text" name="title" required>
                    </div>
                    <div>
                        <label for="author">Author</label>
                        <input id="author" type="text" name="author" required>
                    </div>
                    <div>
                        <label for="availableCopies">Available Copies</label>
                        <input id="availableCopies" type="number" name="availableCopies" min="0" required>
                    </div>
                </div>
                <div class="button-row">
                    <button type="submit">Add Book</button>
                </div>
            </form>
        </div>

        <div class="quick-actions">
            <div class="panel">
                <h2>Issue Book</h2>
                <form action="library" method="post">
                    <input type="hidden" name="action" value="issue">
                    <label for="issueBookId">Book ID</label>
                    <input id="issueBookId" type="number" name="bookId" required>
                    <div class="button-row">
                        <button type="submit">Issue Book</button>
                    </div>
                </form>
            </div>

            <div class="panel">
                <h2>Return Book</h2>
                <form action="library" method="post">
                    <input type="hidden" name="action" value="return">
                    <label for="returnBookId">Book ID</label>
                    <input id="returnBookId" type="number" name="bookId" required>
                    <div class="button-row">
                        <button class="return-button" type="submit">Return Book</button>
                    </div>
                </form>
            </div>
        </div>
    </section>

    <section>
        <h2>Book Inventory</h2>
        <div class="table-wrap">
            <table>
                <tr>
                    <th>Book ID</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Available Copies</th>
                    <th>Status</th>
                </tr>
                <%
                    if (books != null && !books.isEmpty()) {
                        for (Book book : books) {
                %>
                <tr>
                    <td><%= book.getBookId() %></td>
                    <td class="book-title"><%= book.getTitle() %></td>
                    <td><%= book.getAuthor() %></td>
                    <td><%= book.getAvailableCopies() %></td>
                    <td>
                        <% if (book.getAvailableCopies() == 0) { %>
                        <span class="badge empty">Unavailable</span>
                        <% } else { %>
                        <span class="badge">Available</span>
                        <% } %>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td class="empty-row" colspan="5">No books found.</td>
                </tr>
                <%
                    }
                %>
            </table>
        </div>
    </section>
</main>
</body>
</html>
