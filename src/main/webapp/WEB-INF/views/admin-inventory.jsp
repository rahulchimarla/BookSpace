<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Inventory Management</title>

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    margin: 0;
    padding: 25px;
}

.container {
    width: 95%;
    margin: 20px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

h2, h3 {
    color: #333;
}

.summary {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
    gap: 20px;
    margin: 25px 0;
}

.card {
    padding: 22px;
    border-radius: 8px;
    background: #f8f9fa;
    border-left: 5px solid #007bff;
}

.card h3 {
    margin: 0 0 12px;
    font-size: 15px;
    color: #666;
}

.card h1 {
    margin: 0;
    font-size: 30px;
}

.low-card {
    border-left-color: #ffc107;
}

.out-card {
    border-left-color: #dc3545;
}

.success {
    color: green;
    margin: 15px 0;
}

.error {
    color: red;
    margin: 15px 0;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th, td {
    padding: 13px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background: #343a40;
    color: white;
}

tr:nth-child(even) {
    background: #f2f2f2;
}

.in-stock {
    color: #28a745;
    font-weight: bold;
}

.low-stock {
    color: #d39e00;
    font-weight: bold;
}

.out-stock {
    color: #dc3545;
    font-weight: bold;
}

input[type="number"] {
    width: 85px;
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

button {
    background: #28a745;
    color: white;
    border: none;
    padding: 9px 13px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #218838;
}

.back-btn {
    display: inline-block;
    margin-top: 25px;
    padding: 11px 16px;
    background: #007bff;
    color: white;
    text-decoration: none;
    border-radius: 5px;
}

.back-btn:hover {
    background: #0056b3;
}

.section {
    margin-top: 35px;
}
</style>

</head>

<body>

<div class="container">

    <h2>Admin Inventory Management</h2>

    <p>Monitor book availability and manage stock quantities.</p>

    <!-- Messages -->

    <c:if test="${not empty successMessage}">
        <p class="success">
            <c:out value="${successMessage}" />
        </p>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <p class="error">
            <c:out value="${errorMessage}" />
        </p>
    </c:if>

    <!-- Inventory Summary -->

    <div class="summary">

        <div class="card">
            <h3>Total Books</h3>
            <h1>${books.size()}</h1>
        </div>

        <div class="card low-card">
            <h3>Low Stock Books</h3>
            <h1>${lowStockBooks.size()}</h1>
        </div>

        <div class="card out-card">
            <h3>Out of Stock Books</h3>
            <h1>${outOfStockBooks.size()}</h1>
        </div>

    </div>

    <!-- All Books -->

    <div class="section">

        <h3>All Books Inventory</h3>

        <table>

            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Book Title</th>
                    <th>ISBN</th>
                    <th>Price</th>
                    <th>Available Stock</th>
                    <th>Stock Status</th>
                    <th>Update Stock</th>
                </tr>
            </thead>

            <tbody>

                <c:choose>

                    <c:when test="${not empty books}">

                        <c:forEach var="book" items="${books}">

                            <tr>

                                <td>
                                    <c:out value="${book.bookId}" />
                                </td>

                                <td>
                                    <c:out value="${book.title}" />
                                </td>

                                <td>
                                    <c:out value="${book.isbn}" />
                                </td>

                                <td>
                                    ₹<c:out value="${book.price}" />
                                </td>

                                <td>
                                    <c:out value="${book.stock}" />
                                </td>

                                <td>

                                    <c:choose>

                                        <c:when test="${book.stock == 0}">
                                            <span class="out-stock">
                                                Out of Stock
                                            </span>
                                        </c:when>

                                        <c:when test="${book.stock <= lowStockLimit}">
                                            <span class="low-stock">
                                                Low Stock
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="in-stock">
                                                In Stock
                                            </span>
                                        </c:otherwise>

                                    </c:choose>

                                </td>

                                <td>

                                    <form action="${pageContext.request.contextPath}/admin/inventory/update-stock"
                                          method="post">

                                        <input type="hidden"
                                               name="bookId"
                                               value="${book.bookId}">

                                        <input type="number"
                                               name="stock"
                                               min="0"
                                               value="${book.stock}"
                                               required>

                                        <button type="submit">
                                            Update
                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>

                    </c:when>

                    <c:otherwise>

                        <tr>
                            <td colspan="7">No books found.</td>
                        </tr>

                    </c:otherwise>

                </c:choose>

            </tbody>

        </table>

    </div>

    <!-- Low Stock Books -->

    <div class="section">

        <h3>Low Stock Alerts</h3>

        <table>

            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Book Title</th>
                    <th>Available Stock</th>
                </tr>
            </thead>

            <tbody>

                <c:choose>

                    <c:when test="${not empty lowStockBooks}">

                        <c:forEach var="book" items="${lowStockBooks}">

                            <tr>
                                <td>${book.bookId}</td>
                                <td><c:out value="${book.title}" /></td>
                                <td class="low-stock">${book.stock}</td>
                            </tr>

                        </c:forEach>

                    </c:when>

                    <c:otherwise>

                        <tr>
                            <td colspan="3">No low-stock books found.</td>
                        </tr>

                    </c:otherwise>

                </c:choose>

            </tbody>

        </table>

    </div>

    <!-- Out of Stock Books -->

    <div class="section">

        <h3>Out of Stock Alerts</h3>

        <table>

            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Book Title</th>
                    <th>Available Stock</th>
                </tr>
            </thead>

            <tbody>

                <c:choose>

                    <c:when test="${not empty outOfStockBooks}">

                        <c:forEach var="book" items="${outOfStockBooks}">

                            <tr>
                                <td>${book.bookId}</td>
                                <td><c:out value="${book.title}" /></td>
                                <td class="out-stock">0</td>
                            </tr>

                        </c:forEach>

                    </c:when>

                    <c:otherwise>

                        <tr>
                            <td colspan="3">No out-of-stock books found.</td>
                        </tr>

                    </c:otherwise>

                </c:choose>

            </tbody>

        </table>

    </div>

    <a class="back-btn"
       href="${pageContext.request.contextPath}/admin/dashboard">
        Back to Dashboard
    </a>

</div>

</body>
</html>