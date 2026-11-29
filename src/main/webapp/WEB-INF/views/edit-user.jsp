<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User - Online Book Store</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 450px;
	margin: 30px auto;
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 0 10px #ccc;
}

h2 {
	text-align: center;
	color: #333;
}

label {
	display: block;
	margin-top: 15px;
	font-weight: bold;
}

input, select {
	width: 100%;
	padding: 10px;
	margin-top: 7px;
	box-sizing: border-box;
	border: 1px solid #ccc;
	border-radius: 5px;
}

button {
	width: 100%;
	padding: 12px;
	margin-top: 22px;
	background: #007bff;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 16px;
}

button:hover {
	background: #0056b3;
}

.back {
	display: block;
	text-align: center;
	margin-top: 18px;
	text-decoration: none;
	color: #007bff;
}
</style>

</head>
<body>

	<div class="container">

		<h2>Edit User</h2>

		<form action="${pageContext.request.contextPath}/users/update"
			method="post">

			<input type="hidden" name="userId"
				value="<c:out value='${user.userId}'/>"> <label>Full
				Name</label> <input type="text" name="name"
				value="<c:out value='${user.name}'/>" maxlength="100" required>

			<label>Email Address</label> <input type="email" name="email"
				value="<c:out value='${user.email}'/>" maxlength="150" required>

			<label>Phone Number</label> <input type="tel" name="phone"
				value="<c:out value='${user.phone}'/>" maxlength="15"
				pattern="[0-9]{10,15}"> <label>User Role</label> <select
				name="role">
				<option value="USER" ${user.role == 'USER' ? 'selected' : ''}>
					USER</option>

				<option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>
					ADMIN</option>
			</select>

			<button type="submit">Update User</button>

		</form>

		<a class="back" href="${pageContext.request.contextPath}/users/list">
			Cancel and Go Back </a>

	</div>

</body>
</html>