<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Payment Management</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 25px;
}

.container {
	width: 95%;
	margin: 30px auto;
	background: white;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

h2 {
	color: #333;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 25px;
}

th, td {
	padding: 13px;
	border: 1px solid #ddd;
	text-align: center;
}

th {
	background: #343a40;
	color: white;
}

tr:nth-child(even) {
	background: #f2f2f2;
}

.status {
	font-weight: bold;
}

.pending {
	color: #d39e00;
}

.paid {
	color: #28a745;
}

.error {
	color: red;
	margin: 15px 0;
}

.success {
	color: green;
	margin: 15px 0;
}

button {
	background: #28a745;
	color: white;
	border: none;
	padding: 9px 14px;
	border-radius: 5px;
	cursor: pointer;
}

button:hover {
	background: #218838;
}

.disabled {
	color: #777;
}

.back-btn {
	display: inline-block;
	margin-top: 25px;
	padding: 10px 15px;
	background: #007bff;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Admin Payment Management</h2>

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
					<th>Payment ID</th>
					<th>Order ID</th>
					<th>Payment Method</th>
					<th>Amount</th>
					<th>Payment Status</th>
					<th>Payment Date</th>
					<th>Action</th>
				</tr>
			</thead>

			<tbody>

				<c:choose>

					<c:when test="${not empty payments}">

						<c:forEach var="payment" items="${payments}">

							<tr>

								<td><c:out value="${payment.paymentId}" /></td>

								<td><c:out value="${payment.orderId}" /></td>

								<td><c:out value="${payment.paymentMethod}" /></td>

								<td>₹<c:out value="${payment.amount}" />
								</td>

								<td><c:choose>

										<c:when test="${payment.paymentStatus eq 'PAID'}">
											<span class="status paid">PAID</span>
										</c:when>

										<c:when test="${payment.paymentStatus eq 'PENDING'}">
											<span class="status pending">PENDING</span>
										</c:when>

										<c:otherwise>
											<span class="status"> <c:out
													value="${payment.paymentStatus}" />
											</span>
										</c:otherwise>

									</c:choose></td>

								<td><c:choose>
										<c:when test="${not empty payment.paymentDate}">
											<c:out value="${payment.paymentDate}" />
										</c:when>
										<c:otherwise>
                                        Not paid
                                    </c:otherwise>
									</c:choose></td>

								<td><c:if
										test="${payment.paymentMethod eq 'COD' and payment.paymentStatus eq 'PENDING'}">

										<form
											action="${pageContext.request.contextPath}/admin/payments/mark-paid"
											method="post">

											<input type="hidden" name="paymentId"
												value="${payment.paymentId}">

											<button type="submit">Mark as Paid</button>

										</form>

									</c:if> <c:if test="${payment.paymentStatus eq 'PAID'}">
										<span class="disabled">Completed</span>
									</c:if></td>

							</tr>

						</c:forEach>

					</c:when>

					<c:otherwise>

						<tr>
							<td colspan="7">No payment records found.</td>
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