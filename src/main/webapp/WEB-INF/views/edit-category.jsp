<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Category</title>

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
	background-color: #ffc107;
	color: #212529;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 16px;
}

button:hover {
	background-color: #e0a800;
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

		<h2>Edit Category Details</h2>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="message error">${errorMessage}</div>
		</c:if>

		<!-- Edit Category Form -->
		<form action="${pageContext.request.contextPath}/categories/update"
			method="post">

			<input type="hidden" name="categoryId" value="${category.categoryId}">

			<label>Category Name</label> <input type="text" name="categoryName"
				value="${category.categoryName}" maxlength="150" required> <label>Description</label>

			<textarea name="description">${category.description}</textarea>

			<button type="submit">Update Category</button>

		</form>

		<a href="${pageContext.request.contextPath}/categories/list"
			class="back-btn"> Cancel </a>

	</div>

</body>
</html>