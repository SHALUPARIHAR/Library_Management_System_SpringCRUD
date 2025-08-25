<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Management - Home</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: url("images/books.jpeg") no-repeat center center fixed;
        background-size: cover;
        margin: 0;
        padding: 0;
    }

    .overlay {
        background: rgba(0, 0, 0, 0.6);  /* dark overlay for readability */
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        text-align: center;
        padding: 40px;
        border-radius: 10px;
        color: white;
    }

    h1 {
        font-size: 36px;
        margin-bottom: 40px;
    }

    .btn {
        display: inline-block;
        padding: 12px 28px;
        margin: 10px;
        font-size: 18px;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        transition: 0.3s;
    }

    .btn-add {
        background-color: #28a745;
    }

    .btn-view {
        background-color: #007bff;
    }

    .btn:hover {
        opacity: 0.85;
        transform: scale(1.05);
    }
</style>
</head>
<body>
    <div class="overlay">
        <div class="container">
            <h1>📚 Book Management System</h1>
            
            <a href="AddBook" class="btn btn-add">➕ Add New Book</a>
            <a href="viewBooks" class="btn btn-view">📖 View All Books</a>
        </div>
    </div>
</body>
</html>
