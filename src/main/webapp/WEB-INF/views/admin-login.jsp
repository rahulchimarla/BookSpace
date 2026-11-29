<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login - Online Book Store</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #eef2ff;
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.login-container {
	width: 380px;
	background: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 5px 25px rgba(0, 0, 0, 0.12);
}

.icon {
	text-align: center;
	font-size: 55px;
	margin-bottom: 12px;
}

h2 {
	text-align: center;
	color: #172554;
	margin-bottom: 8px;
}

.subtitle {
	text-align: center;
	color: #777;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-bottom: 7px;
	font-weight: bold;
}

input {
	width: 100%;
	padding: 12px;
	margin-bottom: 18px;
	border: 1px solid #ccc;
	border-radius: 6px;
}

button {
	width: 100%;
	padding: 13px;
	background: #172554;
	color: white;
	border: none;
	border-radius: 6px;
	font-size: 16px;
	cursor: pointer;
}

button:hover {
	background: #263d80;
}

.error {
	color: #dc2626;
	text-align: center;
	margin-bottom: 15px;
}

.back {
	text-align: center;
	margin-top: 22px;
}

.back a {
	color: #2563eb;
	text-decoration: none;
}
</style>
</head>

<body>

	<div class="login-container">

		<div class="icon">👨‍💼</div>

		<h2>Admin Login</h2>

		<p class="subtitle">Access the administration dashboard</p>

		<c:if test="${not empty errorMessage}">
			<p class="error">
				<c:out value="${errorMessage}" />
			</p>
		</c:if>

		<form action="${pageContext.request.contextPath}/auth/login"
			method="post">

			<input type="hidden" name="expectedRole" value="ADMIN"> <label>Email
				Address</label> <input type="email" name="email"
				placeholder="Enter admin email" required> <label>Password</label>
			<input type="password" name="password" placeholder="Enter password"
				required>

			<button type="submit">Admin Login</button>

		</form>

		<div class="back">
			<a href="${pageContext.request.contextPath}/home"> ← Back to Home
			</a>
		</div>

	</div>

</body>
</html>