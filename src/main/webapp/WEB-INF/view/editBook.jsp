<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cjc.model.Book" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Book</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 40%;
            margin: 60px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin: 10px 0 5px;
            font-weight: bold;
        }

        input {
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            margin-top: 20px;
            padding: 12px;
            border: none;
            background: #28a745;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            opacity: 0.9;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #007bff;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Book</h2>
        <%
            Book book = (Book) request.getAttribute("book");
            if (book != null) {
        %>
        <form action="updateBook" method="post">
            <input type="hidden" name="id" value="<%= book.getId() %>">

            <label for="title">Title:</label>
            <input type="text" name="title" value="<%= book.getTitle() %>" required>

            <label for="author">Author:</label>
            <input type="text" name="author" value="<%= book.getAuthor() %>" required>

            <label for="price">Price:</label>
            <input type="number" name="price" step="0.01" value="<%= book.getPrice() %>" required>

            <button type="submit">Update Book</button>
        </form>
        <% } %>
        <a href="viewBooks" class="back-link">← Back to Book List</a>
    </div>
</body>
</html>
