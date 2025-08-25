<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cjc.model.Book" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #007bff;
            color: white;
            padding: 10px;
            text-align: left;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        a {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 14px;
            color: white;
        }

        .btn-edit {
            background-color: #28a745;
        }

        .btn-delete {
            background-color: #dc3545;
        }

        .btn-add {
            display: inline-block;
            margin-top: 20px;
            background-color: #007bff;
            padding: 10px 20px;
            border-radius: 5px;
        }

        .btn-add:hover, .btn-edit:hover, .btn-delete:hover {
            opacity: 0.9;
        }

        .no-data {
            text-align: center;
            color: #666;
            padding: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Book List</h2>
        
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>Price</th>
                <th>Edit</th>
                <th>Delete</th>
            </tr>

            <%
                List<Book> books = (List<Book>) request.getAttribute("books");
                if (books != null && !books.isEmpty()) {
                    for (Book book : books) {
            %>
            <tr>
                <td><%= book.getId() %></td>
                <td><%= book.getTitle()%></td>
                <td><%= book.getAuthor() %></td>
                <td><%= book.getPrice() %></td>
                <td>
                    <a href="editBook?id=<%= book.getId() %>" class="btn-edit">Edit</a>
                </td>
                <td>
                   <a href="deleteBook?id=<%=book.getId()%>" class="btn-delete" onclick="return confirm('Are you sure you want to delete this book?');">Delete</a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="6" class="no-data">No books available</td>
            </tr>
            <%
                }
            %>
        </table>

        <div style="text-align:center;">
            <a href="AddBook" class="btn-add">+ Add New Book</a>
        </div>
    </div>
</body>
</html>
