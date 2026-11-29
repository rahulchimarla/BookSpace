<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Reviews - Admin</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	max-width: 1250px;
	margin: 30px auto;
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

table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	padding: 13px;
	text-align: center;
	border: 1px solid #ddd;
	overflow-wrap: anywhere;
}

th {
	background: #343a40;
	color: white;
}

tr:nth-child(even) {
	background: #f8f9fa;
}

.stars {
	color: #f5a623;
	font-size: 20px;
}

.delete-btn {
	background: #dc3545;
	color: white;
	padding: 9px 13px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

.delete-btn:hover {
	background: #bb2d3b;
}

.back-btn {
	display: inline-block;
	margin-top: 25px;
	padding: 11px 20px;
	background: #343a40;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.empty-message {
	text-align: center;
	padding: 25px;
	color: #777;
}

.message {
	padding: 12px;
	margin-bottom: 15px;
	border-radius: 5px;
	text-align: center;
}

.success {
	background: #d1e7dd;
	color: #0f5132;
}

.error {
	background: #f8d7da;
	color: #842029;
}

@media ( max-width : 850px) {
	.table-wrapper {
		overflow-x: auto;
	}
	table {
		min-width: 950px;
	}
}
</style>
</head>

<body>

	<div class="container">

		<h2>Customer Reviews Management</h2>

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

		<c:choose>

			<c:when test="${not empty reviews}">

				<div class="table-wrapper">

					<table>

						<thead>
							<tr>
								<th>Review ID</th>
								<th>Customer Name</th>
								<th>Book Title</th>
								<th>Rating</th>
								<th>Review Comment</th>
								<th>Created At</th>
								<th>Action</th>
							</tr>
						</thead>

						<tbody>

							<c:forEach var="review" items="${reviews}">

								<tr>

									<td><c:out value="${review.reviewId}" /></td>

									<td><c:out value="${review.userName}" /></td>

									<td><c:out value="${review.bookTitle}" /></td>

									<td><span class="stars"> <c:choose>
												<c:when test="${review.rating == 5}">
                                                ★★★★★
                                            </c:when>
												<c:when test="${review.rating == 4}">
                                                ★★★★☆
                                            </c:when>
												<c:when test="${review.rating == 3}">
                                                ★★★☆☆
                                            </c:when>
												<c:when test="${review.rating == 2}">
                                                ★★☆☆☆
                                            </c:when>
												<c:otherwise>
                                                ★☆☆☆☆
                                            </c:otherwise>
											</c:choose>
									</span> <br> <c:out value="${review.rating}" /> / 5</td>

									<td><c:out value="${review.reviewText}" /></td>

									<td><c:out value="${review.createdAt}" /></td>

									<td>

										<form
											action="${pageContext.request.contextPath}/admin/reviews/delete/${review.reviewId}"
											method="post"
											onsubmit="return confirm('Are you sure you want to delete this review?');">

											<button type="submit" class="delete-btn">Delete
												Review</button>

										</form>

									</td>

								</tr>

							</c:forEach>

						</tbody>

					</table>

				</div>

			</c:when>

			<c:otherwise>

				<div class="empty-message">
					<h3>No customer reviews available.</h3>
				</div>

			</c:otherwise>

		</c:choose>

		<a href="${pageContext.request.contextPath}/admin/dashboard"
			class="back-btn"> Back to Dashboard </a>

	</div>

</body>
</html>