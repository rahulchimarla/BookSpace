<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Access Denied - Online Book Store</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 0;
}

.container {
	width: 450px;
	margin: 120px auto;
	padding: 35px;
	background-color: white;
	text-align: center;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
	color: #dc3545;
	font-size: 32px;
}

p {
	color: #555;
	font-size: 16px;
	line-height: 1.6;
}

.button {
	display: inline-block;
	padding: 12px 20px;
	margin-top: 15px;
	background-color: #0d6efd;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.button:hover {
	background-color: #084298;
}
</style>

</head>

<body>

	<div class="container">

		<h1>403 - Access Denied</h1>

		<p>Sorry! You don't have permission to access this page.</p>

		<p>This page is available only to authorized administrators.</p>

		<a href="${pageContext.request.contextPath}/books/list" class="button">
			Back to Book Store </a>

	</div>

</body>
</html>