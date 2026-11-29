<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Login</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f4f4;
	margin: 0;
	padding: 0;
}

.login-container {
	width: 350px;
	margin: 100px auto;
	background: white;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 0 10px #ccc;
}

h2 {
	text-align: center;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-bottom: 7px;
}

input {
	width: 100%;
	padding: 10px;
	margin-bottom: 18px;
	box-sizing: border-box;
	border: 1px solid #ccc;
	border-radius: 4px;
}

button {
	width: 100%;
	padding: 11px;
	background-color: #007bff;
	color: white;
	border: none;
	border-radius: 4px;
	cursor: pointer;
	font-size: 16px;
}

button:hover {
	background-color: #0056b3;
}

.error {
	color: red;
	text-align: center;
	margin-bottom: 15px;
}

.register {
	text-align: center;
	margin-top: 20px;
}
</style>

</head>

<body>

	<div class="login-container">

		<h2>Customer Login</h2>

		<c:if test="${not empty errorMessage}">
			<p class="error">${errorMessage}</p>
		</c:if>

		<c:if test="${not empty successMessage}">
			<p style="color: green; text-align: center;">${successMessage}</p>
		</c:if>

		<form action="${pageContext.request.contextPath}/auth/login"
			method="post">

			<label>Email Address</label> <input type="email" name="email"
				placeholder="Enter your email" required> <label>Password</label>

			<input type="password" name="password"
				placeholder="Enter your password" required>

			<button type="submit">Login</button>

		</form>

		<div class="register">
			<p>Don't have an account?</p>

			<a href="${pageContext.request.contextPath}/users/add"> Register
				Here </a>
		</div>

	</div>

</body>
</html>