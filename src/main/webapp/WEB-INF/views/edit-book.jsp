<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Edit Book - Online Book Store</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	max-width: 600px;
	margin: auto;
	background-color: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #333;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-top: 15px;
	font-weight: bold;
	color: #444;
}

input, textarea {
	width: 100%;
	padding: 11px;
	margin-top: 7px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
	font-size: 14px;
}

textarea {
	resize: vertical;
	height: 90px;
}

.btn {
	display: inline-block;
	padding: 12px 20px;
	border: none;
	border-radius: 5px;
	color: white;
	text-decoration: none;
	cursor: pointer;
	margin-top: 20px;
	font-size: 14px;
}

.update-btn {
	background-color: #198754;
}

.back-btn {
	background-color: #343a40;
}

.error {
	color: #dc3545;
	text-align: center;
	margin-bottom: 15px;
}

.buttons {
	text-align: center;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Edit Book Details</h2>

		<p class="error">${errorMessage}</p>

		<form action="${pageContext.request.contextPath}/books/update"
			method="post">

			<input type="hidden" name="bookId" value="${book.bookId}"> <label>Book
				Title</label> <input type="text" name="title" value="${book.title}" required>

			<label>ISBN</label> <input type="text" name="isbn"
				value="${book.isbn}" required> <label>Price</label> <input
				type="number" name="price" value="${book.price}" min="0.01"
				step="0.01" required> <label>Stock</label> <input
				type="number" name="stock" value="${book.stock}" min="0" required>

			<label>Description</label>
			<textarea name="description">${book.description}</textarea>

			<label>Author ID</label> <input type="number" name="authorId"
				value="${book.authorId}" min="1" required> <label>Category
				ID</label> <input type="number" name="categoryId" value="${book.categoryId}"
				min="1" required>

			<div class="buttons">

				<button type="submit" class="btn update-btn">Update Book</button>

				<a href="${pageContext.request.contextPath}/books/list"
					class="btn back-btn"> Cancel </a>

			</div>

		</form>

	</div>

</body>
</html>