<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Manage Orders - Admin</title>

<style>
body {
	font-family: Arial, sans-serif;
	margin: 0;
	background-color: #f4f6f9;
}

.navbar {
	background-color: #222;
	color: white;
	padding: 18px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.navbar h2 {
	margin: 0;
}

.navbar a {
	color: white;
	text-decoration: none;
	margin-left: 15px;
}

.container {
	width: 94%;
	margin: 35px auto;
}

h2 {
	color: #333;
}

table {
	width: 100%;
	border-collapse: collapse;
	background-color: white;
	margin-top: 20px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

th, td {
	padding: 13px;
	text-align: center;
	border: 1px solid #ddd;
}

th {
	background-color: #343a40;
	color: white;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

.details-btn {
	background-color: #007bff;
	color: white;
	padding: 8px 12px;
	text-decoration: none;
	border-radius: 5px;
}

.update-btn {
	background-color: #28a745;
	color: white;
	padding: 8px 12px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

select {
	padding: 8px;
	border: 1px solid #ccc;
	border-radius: 5px;
}

.back-btn {
	display: inline-block;
	margin-top: 25px;
	padding: 10px 15px;
	background-color: #28a745;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.empty {
	text-align: center;
	padding: 25px;
}

.success {
	color: green;
	font-weight: bold;
}

.error {
	color: red;
	font-weight: bold;
}
</style>

</head>

<body>

	<div class="navbar">

		<h2>Admin - Order Management</h2>

		<div>
			<a href="${pageContext.request.contextPath}/admin/dashboard">
				Dashboard </a> <a href="${pageContext.request.contextPath}/auth/logout">
				Logout </a>
		</div>

	</div>


	<div class="container">

		<h2>All Customer Orders</h2>

		<c:if test="${not empty successMessage}">
			<p class="success">
				<c:out value="${successMessage}" />
			</p>
		</c:if>

		<c:if test="${not empty errorMessage}">
			<p class="error">
				<c:out value="${errorMessage}" />
			</p>
		</c:if>


		<table>

			<thead>

				<tr>
					<th>Order ID</th>
					<th>Customer ID</th>
					<th>Order Date</th>
					<th>Total Amount</th>
					<th>Current Status</th>
					<th>Update Status</th>
					<th>Action</th>
				</tr>

			</thead>

			<tbody>

				<c:choose>

					<c:when test="${not empty orders}">

						<c:forEach var="order" items="${orders}">

							<tr>

								<td><c:out value="${order.orderId}" /></td>

								<td><c:out value="${order.userId}" /></td>

								<td><c:out value="${order.orderDate}" /></td>

								<td>₹<c:out value="${order.totalAmount}" />
								</td>

								<td><c:out value="${order.status}" /></td>

								<td>

									<form
										action="${pageContext.request.contextPath}/admin/orders/update-status"
										method="post">

										<input type="hidden" name="orderId" value="${order.orderId}">

										<select name="status" required>

											<option value="PLACED"
												<c:if test="${order.status eq 'PLACED'}">selected</c:if>>
												PLACED</option>

											<option value="CONFIRMED"
												<c:if test="${order.status eq 'CONFIRMED'}">selected</c:if>>
												CONFIRMED</option>

											<option value="SHIPPED"
												<c:if test="${order.status eq 'SHIPPED'}">selected</c:if>>
												SHIPPED</option>

											<option value="DELIVERED"
												<c:if test="${order.status eq 'DELIVERED'}">selected</c:if>>
												DELIVERED</option>

										</select>

										<button type="submit" class="update-btn">Update</button>

									</form>

								</td>

								<td><a class="details-btn"
									href="${pageContext.request.contextPath}/orders/details/${order.orderId}">
										View Details </a></td>

							</tr>

						</c:forEach>

					</c:when>

					<c:otherwise>

						<tr>
							<td colspan="7" class="empty">No customer orders found.</td>
						</tr>

					</c:otherwise>

				</c:choose>

			</tbody>

		</table>

		<a class="back-btn"
			href="${pageContext.request.contextPath}/admin/dashboard"> Back
			to Dashboard </a>

	</div>

</body>
</html>