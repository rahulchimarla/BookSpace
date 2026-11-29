<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Not Found</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 450px;
	margin: 100px auto;
	background: white;
	padding: 35px;
	text-align: center;
	border-radius: 10px;
	box-shadow: 0 0 10px #ccc;
}

h2 {
	color: #dc3545;
}

p {
	color: #555;
	margin: 20px 0;
}

a {
	display: inline-block;
	padding: 12px 20px;
	background: #007bff;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

a:hover {
	background: #0056b3;
}
</style>

</head>
<body>

	<div class="container">

		<h2>User Not Found!</h2>

		<p>Sorry, the requested user does not exist or the user ID is
			invalid.</p>

		<a href="${pageContext.request.contextPath}/users/list"> Back to
			User List </a>

	</div>

</body>
</html>