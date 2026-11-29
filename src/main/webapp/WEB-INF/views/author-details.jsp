<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Author Details</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 450px;
	margin: 50px auto;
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

.details {
	margin-bottom: 20px;
}

.details label {
	font-weight: bold;
	color: #555;
}

.details p {
	padding: 10px;
	background-color: #f4f6f9;
	border-radius: 5px;
	color: #333;
	word-wrap: break-word;
}

.back-btn {
	display: block;
	text-align: center;
	padding: 12px;
	background-color: #0d6efd;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.back-btn:hover {
	background-color: #084298;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Author Details</h2>

		<div class="details">
			<label>Author ID</label>
			<p>${author.authorId}</p>
		</div>

		<div class="details">
			<label>Author Name</label>
			<p>${author.authorName}</p>
		</div>

		<div class="details">
			<label>Biography</label>
			<p>${not empty author.biography ? author.biography : 'No biography available.'}</p>
		</div>

		<a href="${pageContext.request.contextPath}/authors/list"
			class="back-btn"> Back to Author List </a>

	</div>

</body>
</html>