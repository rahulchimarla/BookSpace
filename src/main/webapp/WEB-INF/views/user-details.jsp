<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Details - Online Book Store</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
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
	background: #007bff;
}

.back {
	background: #555;
}
</style>
</head>

<body>

	<div class="container">

		<h2>User Details</h2>

		<div class="details">

			<p>
				<strong>User ID:</strong>
				<c:out value="${user.userId}" />
			</p>

			<p>
				<strong>Name:</strong>
				<c:out value="${user.name}" />
			</p>

			<p>
				<strong>Email:</strong>
				<c:out value="${user.email}" />
			</p>

			<p>
				<strong>Phone:</strong>
				<c:out value="${user.phone}" />
			</p>

			<p>
				<strong>Role:</strong>
				<c:out value="${user.role}" />
			</p>

			<p>
				<strong>Created At:</strong>
				<c:out value="${user.createdAt}" />
			</p>

		</div>

		<div class="buttons">

			<a class="edit"
				href="${pageContext.request.contextPath}/users/edit/${user.userId}">
				Edit User </a> <a class="back"
				href="${pageContext.request.contextPath}/users/list"> Back to
				Users </a>

		</div>

	</div>

</body>
</html>