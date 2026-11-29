<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Management - Online Book Store</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	max-width: 1100px;
	margin: auto;
	background: white;
	padding: 25px;
	border-radius: 10px;
	box-shadow: 0 0 10px #ccc;
}

h2 {
	text-align: center;
	color: #333;
}

.top {
	margin: 20px 0;
	text-align: right;
}

.add-btn {
	background: #28a745;
	color: white;
	padding: 10px 16px;
	text-decoration: none;
	border-radius: 5px;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
}

th, td {
	padding: 12px;
	text-align: left;
	border: 1px solid #ddd;
}

th {
	background: #007bff;
	color: white;
}

tr:nth-child(even) {
	background: #f2f2f2;
}

.action {
	display: inline-block;
	padding: 6px 10px;
	margin: 2px;
	color: white;
	text-decoration: none;
	border-radius: 4px;
	border: none;
	cursor: pointer;
	font-size: 13px;
}

.view {
	background: #17a2b8;
}

.edit {
	background: #ffc107;
	color: #222;
}

.delete {
	background: #dc3545;
}

.message {
	padding: 12px;
	margin: 10px 0;
	border-radius: 5px;
}

.success {
	background: #d4edda;
	color: #155724;
}

.error {
	background: #f8d7da;
	color: #721c24;
}

.empty {
	text-align: center;
	padding: 20px;
}

.back {
	display: inline-block;
	margin-top: 20px;
	color: #007bff;
	text-decoration: none;
}
</style>

</head>
<body>

	<div class="container">

		<h2>User Management</h2>

		<c:if test="${not empty successMessage}">
			<div class="message success">
				<c:out value="${successMessage}" />
			</div>
		</c:if>

		<c:if test="${not empty errorMessage}">
			<div class="message error">
				<c:out value="${errorMessage}" />
			</div>
		</c:if>

		<div class="top">
			<a class="add-btn"
				href="${pageContext.request.contextPath}/users/add"> + Add New
				User </a>
		</div>

		<table>

			<thead>
				<tr>
					<th>User ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Phone</th>
					<th>Role</th>
					<th>Created At</th>
					<th>Actions</th>
				</tr>
			</thead>

			<tbody>

				<c:choose>

					<c:when test="${not empty users}">

						<c:forEach var="user" items="${users}">

							<tr>
								<td><c:out value="${user.userId}" /></td>
								<td><c:out value="${user.name}" /></td>
								<td><c:out value="${user.email}" /></td>
								<td><c:out value="${user.phone}" /></td>
								<td><c:out value="${user.role}" /></td>
								<td><c:out value="${user.createdAt}" /></td>

								<td><a class="action view"
									href="${pageContext.request.contextPath}/users/details/${user.userId}">
										View </a> <a class="action edit"
									href="${pageContext.request.contextPath}/users/edit/${user.userId}">
										Edit </a>

									<form
										action="${pageContext.request.contextPath}/users/delete/${user.userId}"
										method="post" style="display: inline;"
										onsubmit="return confirm('Are you sure you want to delete this user?');">

										<button type="submit" class="action delete">Delete</button>

									</form></td>
							</tr>

						</c:forEach>

					</c:when>

					<c:otherwise>

						<tr>
							<td colspan="7" class="empty">No users found.</td>
						</tr>

					</c:otherwise>

				</c:choose>

			</tbody>

		</table>

		<a class="back" href="${pageContext.request.contextPath}/books/list">
			← Back to Books </a>

	</div>

</body>
</html>