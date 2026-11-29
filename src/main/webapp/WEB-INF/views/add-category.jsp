<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Category</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 450px;
	margin: 40px auto;
	background: white;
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
	margin-bottom: 8px;
	font-weight: bold;
}

input, textarea {
	width: 100%;
	padding: 10px;
	margin-bottom: 20px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
	font-size: 14px;
}

textarea {
	height: 120px;
	resize: vertical;
}

button {
	width: 100%;
	padding: 12px;
	background-color: #198754;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 16px;
}

button:hover {
	background-color: #146c43;
}

.back-btn {
	display: block;
	text-align: center;
	margin-top: 20px;
	color: #0d6efd;
	text-decoration: none;
}

.message {
	text-align: center;
	padding: 10px;
	margin-bottom: 15px;
	border-radius: 5px;
}

.error {
	background-color: #f8d7da;
	color: #842029;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Add New Category</h2>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="message error">${errorMessage}</div>
		</c:if>

		<!-- Add Category Form -->
		<form action="${pageContext.request.contextPath}/categories/add"
			method="post">

			<label>Category Name</label> <input type="text" name="categoryName"
				placeholder="Enter category name" maxlength="150" required>

			<label>Description</label>

			<textarea name="description" placeholder="Enter category description"></textarea>

			<button type="submit">Add Category</button>

		</form>

		<a href="${pageContext.request.contextPath}/categories/list"
			class="back-btn"> Back to Category List </a>

	</div>

</body>
</html>