<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Author Not Found</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	text-align: center;
	padding: 100px 20px;
}

.container {
	background: white;
	width: 400px;
	margin: auto;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h2 {
	color: #dc3545;
}

p {
	color: #555;
}

a {
	display: inline-block;
	padding: 10px 18px;
	background-color: #0d6efd;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Author Not Found!</h2>

		<p>${errorMessage}</p>

		<a href="${pageContext.request.contextPath}/authors/list"> Back to
			Author List </a>

	</div>

</body>
</html>