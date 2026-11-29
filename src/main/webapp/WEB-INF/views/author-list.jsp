<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Book Store - All Authors</title>

<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 90%;
	margin: auto;
	background: white;
	padding: 25px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #333;
	margin-bottom: 25px;
}

.add-btn {
	display: inline-block;
	padding: 10px 18px;
	background-color: #198754;
	color: white;
	text-decoration: none;
	border-radius: 5px;
	margin-bottom: 20px;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 12px;
	border: 1px solid #ddd;
	text-align: left;
}

th {
	background-color: #343a40;
	color: white;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

.view-btn, .edit-btn, .delete-btn {
	display: inline-block;
	padding: 8px 10px;
	text-decoration: none;
	border: none;
	border-radius: 5px;
	font-size: 13px;
	margin: 3px;
	cursor: pointer;
}

.view-btn {
	background-color: #0d6efd;
	color: white;
}

.edit-btn {
	background-color: #ffc107;
	color: #212529;
}

.delete-btn {
	background-color: #dc3545;
	color: white;
}

.view-btn:hover {
	background-color: #084298;
}

.edit-btn:hover {
	background-color: #e0a800;
}

.delete-btn:hover {
	background-color: #bb2d3b;
}

.empty-message {
	text-align: center;
	color: #777;
	padding: 20px;
}

.message {
	text-align: center;
	padding: 10px;
	margin-bottom: 15px;
	border-radius: 5px;
}

.success {
	background-color: #d1e7dd;
	color: #0f5132;
}

.error {
	background-color: #f8d7da;
	color: #842029;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Online Book Store - Author Management</h2>

		<!-- Success Message -->
		<c:if test="${not empty successMessage}">
			<div class="message success">${successMessage}</div>
		</c:if>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="message error">${errorMessage}</div>
		</c:if>

		<!-- Add Author Button -->
		<a href="${pageContext.request.contextPath}/authors/add"
			class="add-btn"> Add New Author </a>

		<!-- Authors Table -->
		<table>

			<thead>
				<tr>
					<th>Author ID</th>
					<th>Author Name</th>
					<th>Biography</th>
					<th>Action</th>
				</tr>
			</thead>

			<tbody>

				<c:forEach var="author" items="${authors}">

					<tr>

						<td>${author.authorId}</td>

						<td>${author.authorName}</td>

						<td>${author.biography}</td>

						<td>
							<!-- View Details --> <a
							href="${pageContext.request.contextPath}/authors/details/${author.authorId}"
							class="view-btn"> View Details </a> <!-- Edit Author --> <a
							href="${pageContext.request.contextPath}/authors/edit/${author.authorId}"
							class="edit-btn"> Edit </a> <!-- Delete Author -->
							<form
								action="${pageContext.request.contextPath}/authors/delete/${author.authorId}"
								method="post" style="display: inline;"
								onsubmit="return confirm('Are you sure you want to delete this author?');">

								<button type="submit" class="delete-btn">Delete</button>

							</form>

						</td>

					</tr>

				</c:forEach>

				<!-- No Authors Found -->
				<c:if test="${empty authors}">
					<tr>
						<td colspan="4" class="empty-message">No authors available.</td>
					</tr>
				</c:if>

			</tbody>

		</table>

		<br> <a href="${pageContext.request.contextPath}/books/list">
			Back to Book Management </a>

	</div>

</body>
</html>