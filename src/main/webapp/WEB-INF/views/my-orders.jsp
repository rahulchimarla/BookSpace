<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Orders | BookSpace</title>

<style>

/* GLOBAL */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, Helvetica, sans-serif;
	background: #f8fafc;
	color: #172554;
}

/* NAVBAR */
.navbar {
	background: #172554;
	color: white;
	padding: 18px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
}

.logo {
	font-size: 25px;
	font-weight: bold;
	color: #fbbf24;
	text-decoration: none;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 25px;
	flex-wrap: wrap;
}

.nav-links a {
	color: white;
	text-decoration: none;
	font-size: 14px;
	transition: 0.3s;
}

.nav-links a:hover {
	color: #fbbf24;
}

/* PAGE HEADER */
.page-header {
	background: linear-gradient(135deg, #172554, #2563eb);
	padding: 45px 7%;
	color: white;
}

.page-header h1 {
	font-size: 32px;
	margin-bottom: 10px;
}

.page-header p {
	color: #dbeafe;
	font-size: 15px;
}

/* MAIN CONTAINER */
.container {
	width: 86%;
	max-width: 1250px;
	margin: 40px auto;
}

/* ALERT MESSAGES */
.message {
	padding: 14px 18px;
	border-radius: 8px;
	margin-bottom: 20px;
	font-size: 14px;
}

.success {
	background: #dcfce7;
	color: #166534;
	border: 1px solid #86efac;
}

.error {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
}

/* SECTION HEADING */
.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	margin-bottom: 25px;
}

.section-heading h2 {
	font-size: 23px;
}

.order-label {
	background: #dbeafe;
	color: #1d4ed8;
	padding: 9px 16px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: bold;
}

/* TABLE CONTAINER */
.table-container {
	background: white;
	border-radius: 14px;
	overflow-x: auto;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
}

/* ORDERS TABLE */
table {
	width: 100%;
	border-collapse: collapse;
	min-width: 750px;
}

thead {
	background: #172554;
	color: white;
}

th {
	padding: 18px 15px;
	text-align: center;
	font-size: 13px;
	font-weight: bold;
}

td {
	padding: 20px 15px;
	text-align: center;
	border-bottom: 1px solid #e2e8f0;
	font-size: 14px;
}

tbody tr:hover {
	background: #f8fafc;
}

tbody tr:last-child td {
	border-bottom: none;
}

/* ORDER ID */
.order-id {
	color: #2563eb;
	font-weight: bold;
}

/* AMOUNT */
.amount {
	color: #172554;
	font-size: 15px;
	font-weight: bold;
}

/* STATUS BADGES */
.status-badge {
	display: inline-block;
	padding: 7px 12px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: bold;
}

/* Individual order statuses */
.status-placed {
	background: #dbeafe;
	color: #1d4ed8;
}

.status-confirmed {
	background: #e0e7ff;
	color: #4338ca;
}

.status-shipped {
	background: #fef3c7;
	color: #92400e;
}

.status-delivered {
	background: #dcfce7;
	color: #166534;
}

.status-cancelled {
	background: #fee2e2;
	color: #991b1b;
}

.status-default {
	background: #e2e8f0;
	color: #475569;
}

/* ACTION BUTTONS */
.action-buttons {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	flex-wrap: wrap;
}

.btn {
	display: inline-block;
	padding: 9px 13px;
	border: none;
	border-radius: 6px;
	text-decoration: none;
	font-size: 12px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

.view-btn {
	background: #2563eb;
	color: white;
}

.view-btn:hover {
	background: #1d4ed8;
}

.cancel-btn {
	background: #fee2e2;
	color: #dc2626;
}

.cancel-btn:hover {
	background: #fecaca;
}

/* EMPTY ORDERS */
.empty-orders {
	background: white;
	text-align: center;
	padding: 75px 20px;
	border-radius: 14px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
}

.empty-icon {
	font-size: 70px;
	margin-bottom: 20px;
}

.empty-orders h2 {
	font-size: 25px;
	margin-bottom: 12px;
}

.empty-orders p {
	color: #64748b;
	font-size: 14px;
	margin-bottom: 25px;
}

.shop-btn {
	display: inline-block;
	background: #2563eb;
	color: white;
	padding: 13px 25px;
	border-radius: 8px;
	text-decoration: none;
	font-weight: bold;
}

.shop-btn:hover {
	background: #1d4ed8;
}

/* BOTTOM ACTION */
.bottom-actions {
	margin-top: 25px;
}

.continue-btn {
	display: inline-block;
	background: #172554;
	color: white;
	padding: 12px 20px;
	border-radius: 7px;
	text-decoration: none;
	font-size: 14px;
	font-weight: bold;
}

.continue-btn:hover {
	background: #2563eb;
}

/* FOOTER */
.footer {
	background: #172554;
	color: #cbd5e1;
	text-align: center;
	padding: 25px;
	margin-top: 70px;
	font-size: 13px;
}

/* RESPONSIVE */
@media ( max-width : 650px) {
	.navbar {
		padding: 18px 5%;
	}
	.nav-links {
		gap: 15px;
	}
	.page-header {
		padding: 35px 5%;
	}
	.page-header h1 {
		font-size: 26px;
	}
	.container {
		width: 92%;
		margin: 25px auto;
	}
	.section-heading h2 {
		font-size: 20px;
	}
}
</style>

</head>

<body>

	<!-- NAVBAR -->

	<nav class="navbar">

		<a href="${pageContext.request.contextPath}/home" class="logo">
			BookSpace </a>

		<div class="nav-links">

			<a href="${pageContext.request.contextPath}/books/list"> Browse
				Books </a> <a href="${pageContext.request.contextPath}/cart/view">
				My Cart </a> <a href="${pageContext.request.contextPath}/wishlist/view">
				Wishlist </a> <a href="${pageContext.request.contextPath}/auth/logout">
				Logout </a>

		</div>

	</nav>


	<!-- PAGE HEADER -->

	<section class="page-header">

		<h1>My Orders</h1>

		<p>Track your orders and manage your BookSpace purchases.</p>

	</section>


	<!-- MAIN CONTENT -->

	<div class="container">


		<!-- SUCCESS MESSAGE -->

		<c:if test="${not empty successMessage}">

			<div class="message success">
				<c:out value="${successMessage}" />
			</div>

		</c:if>


		<!-- ERROR MESSAGE -->

		<c:if test="${not empty errorMessage}">

			<div class="message error">
				<c:out value="${errorMessage}" />
			</div>

		</c:if>


		<!-- SECTION HEADING -->

		<div class="section-heading">

			<h2>Order History</h2>

			<span class="order-label"> Your Purchases </span>

		</div>


		<!-- ORDERS CONTENT -->

		<c:choose>

			<c:when test="${not empty orders}">

				<div class="table-container">

					<table>

						<thead>

							<tr>
								<th>Order ID</th>
								<th>Order Date</th>
								<th>Total Amount</th>
								<th>Status</th>
								<th>Actions</th>
							</tr>

						</thead>


						<tbody>

							<c:forEach var="order" items="${orders}">

								<tr>

									<td class="order-id"><c:out value="${order.orderId}" /></td>


									<td><c:out value="${order.orderDate}" /></td>


									<td class="amount">₹<c:out value="${order.totalAmount}" />

									</td>


									<td><c:choose>

											<c:when test="${order.status eq 'PLACED'}">

												<span class="status-badge status-placed"> PLACED </span>

											</c:when>

											<c:when test="${order.status eq 'CONFIRMED'}">

												<span class="status-badge status-confirmed">
													CONFIRMED </span>

											</c:when>

											<c:when test="${order.status eq 'SHIPPED'}">

												<span class="status-badge status-shipped"> SHIPPED </span>

											</c:when>

											<c:when test="${order.status eq 'DELIVERED'}">

												<span class="status-badge status-delivered">
													DELIVERED </span>

											</c:when>

											<c:when test="${order.status eq 'CANCELLED'}">

												<span class="status-badge status-cancelled">
													CANCELLED </span>

											</c:when>

											<c:otherwise>

												<span class="status-badge status-default"> <c:out
														value="${order.status}" />
												</span>

											</c:otherwise>

										</c:choose></td>


									<td>

										<div class="action-buttons">

											<a class="btn view-btn"
												href="${pageContext.request.contextPath}/orders/details/${order.orderId}">

												View Details </a>


											<c:if
												test="${order.status eq 'PLACED' or order.status eq 'CONFIRMED'}">

												<form
													action="${pageContext.request.contextPath}/orders/cancel/${order.orderId}"
													method="post"
													onsubmit="return confirm('Are you sure you want to cancel this order?');">

													<button type="submit" class="btn cancel-btn">

														Cancel</button>

												</form>

											</c:if>

										</div>

									</td>

								</tr>

							</c:forEach>

						</tbody>

					</table>

				</div>

			</c:when>


			<c:otherwise>

				<div class="empty-orders">

					<div class="empty-icon">📦</div>

					<h2>No Orders Yet!</h2>

					<p>You haven't placed any orders yet. Explore our bookstore and
						discover your next favourite book.</p>

					<a href="${pageContext.request.contextPath}/books/list"
						class="shop-btn"> Explore Books </a>

				</div>

			</c:otherwise>

		</c:choose>


		<!-- BOTTOM ACTION -->

		<div class="bottom-actions">

			<a href="${pageContext.request.contextPath}/books/list"
				class="continue-btn"> ← Continue Shopping </a>

		</div>


	</div>


	<!-- FOOTER -->

	<footer class="footer">

		<p>© 2026 BookSpace – Online Bookstore Management Platform. All
			Rights Reserved.</p>

	</footer>


</body>

</html>