<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Category Details</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 500px;
	margin: 50px auto;
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 0 10px #ccc;
}

h2 {
	text-align: center;
	color: #333;
}

.details {
	margin-top: 25px;
	line-height: 2;
}

.buttons {
	margin-top: 25px;
	text-align: center;
}

a {
	display: inline-block;
	padding: 10px 18px;
	margin: 5px;
	text-decoration: none;
	color: white;
	border-radius: 5px;
}

.edit {
	background-color: #007bff;
}

.back {
	background-color: #555;
}
</style>

</head>
<body>

	<div class="container">

		<h2>Category Details</h2>

		<div class="details">

			<p>
				<strong>Category ID:</strong>
				<c:out value="${category.categoryId}" />
			</p>

			<p>
				<strong>Category Name:</strong>
				<c:out value="${category.categoryName}" />
			</p>

			<p>
				<strong>Description:</strong>
				<c:out value="${category.description}" />
			</p>

		</div>

		<div class="buttons">

			<a class="edit"
				href="${pageContext.request.contextPath}/categories/edit/${category.categoryId}">
				Edit Category </a> <a class="back"
				href="${pageContext.request.contextPath}/categories/list"> Back
				to Categories </a>

		</div>

	</div>

</body>
</html>