<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Shopping Cart | BookSpace</title>

<style>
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
.alert {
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

/* CART LAYOUT */
.cart-layout {
	display: grid;
	grid-template-columns: 1fr 350px;
	gap: 25px;
	align-items: start;
}

/* CART ITEMS SECTION */
.cart-section {
	background: white;
	border-radius: 14px;
	padding: 25px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
}

.section-title {
	font-size: 21px;
	margin-bottom: 22px;
	color: #172554;
}

/* CART ITEM */
.cart-item {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 20px;
	padding: 22px 0;
	border-bottom: 1px solid #e2e8f0;
}

.book-icon {
	width: 85px;
	height: 105px;
	min-width: 85px;
	background: linear-gradient(135deg, #dbeafe, #bfdbfe);
	border-radius: 9px;
	display: flex;
	justify-content: center;
	align-items: center;
	font-size: 38px;
}

.book-info {
	flex: 1;
}

.book-info h3 {
	font-size: 17px;
	margin-bottom: 8px;
	color: #172554;
}

.book-info p {
	color: #64748b;
	font-size: 14px;
	margin-bottom: 8px;
}

.book-price {
	font-weight: bold;
	color: #2563eb;
	font-size: 16px;
}

/* QUANTITY */
.quantity-form {
	display: flex;
	align-items: center;
	gap: 8px;
	margin-top: 12px;
}

.quantity-form input {
	width: 65px;
	padding: 8px;
	border: 1px solid #cbd5e1;
	border-radius: 6px;
	text-align: center;
	font-size: 14px;
}

.update-btn {
	background: #2563eb;
	color: white;
	border: none;
	padding: 9px 13px;
	border-radius: 6px;
	cursor: pointer;
	font-size: 12px;
}

.update-btn:hover {
	background: #1d4ed8;
}

/* ITEM SUBTOTAL */
.item-subtotal {
	text-align: right;
	min-width: 100px;
}

.item-subtotal h3 {
	color: #172554;
	font-size: 17px;
	margin-bottom: 15px;
}

/* REMOVE BUTTON */
.remove-form button {
	border: none;
	background: none;
	color: #dc2626;
	cursor: pointer;
	font-size: 13px;
}

.remove-form button:hover {
	text-decoration: underline;
}

/* CART ACTIONS */
.cart-actions {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: 25px;
	flex-wrap: wrap;
	gap: 15px;
}

.continue-btn {
	text-decoration: none;
	color: #2563eb;
	font-weight: bold;
	font-size: 14px;
}

.clear-btn {
	background: #fee2e2;
	color: #dc2626;
	border: none;
	padding: 11px 17px;
	border-radius: 7px;
	cursor: pointer;
	font-size: 13px;
}

/* ORDER SUMMARY */
.summary-section {
	background: white;
	padding: 25px;
	border-radius: 14px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
	position: sticky;
	top: 20px;
}

.summary-section h2 {
	font-size: 21px;
	margin-bottom: 25px;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	margin-bottom: 18px;
	font-size: 14px;
	color: #64748b;
}

.summary-row strong {
	color: #172554;
}

.summary-total {
	border-top: 1px solid #e2e8f0;
	padding-top: 20px;
	margin-top: 20px;
	font-size: 18px;
	color: #172554;
	font-weight: bold;
}

/* CHECKOUT BUTTON */
.checkout-btn {
	width: 100%;
	background: #2563eb;
	color: white;
	border: none;
	padding: 15px;
	border-radius: 8px;
	font-size: 15px;
	font-weight: bold;
	cursor: pointer;
	margin-top: 20px;
	transition: 0.3s;
}

.checkout-btn:hover {
	background: #1d4ed8;
}

.checkout-note {
	text-align: center;
	color: #64748b;
	font-size: 12px;
	margin-top: 15px;
}

/* EMPTY CART */
.empty-cart {
	background: white;
	text-align: center;
	padding: 70px 20px;
	border-radius: 14px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
}

.empty-icon {
	font-size: 65px;
	margin-bottom: 20px;
}

.empty-cart h2 {
	font-size: 25px;
	margin-bottom: 12px;
}

.empty-cart p {
	color: #64748b;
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

/* FOOTER */
.footer {
	background: #172554;
	color: #cbd5e1;
	text-align: center;
	padding: 25px;
	margin-top: 70px;
	font-size: 13px;
}

/* RESPONSIVE DESIGN */
@media ( max-width : 900px) {
	.cart-layout {
		grid-template-columns: 1fr;
	}
	.summary-section {
		position: static;
	}
}

@media ( max-width : 600px) {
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
		font-size: 25px;
	}
	.container {
		width: 92%;
		margin: 25px auto;
	}
	.cart-section {
		padding: 17px;
	}
	.cart-item {
		flex-wrap: wrap;
		align-items: flex-start;
	}
	.book-icon {
		width: 65px;
		height: 85px;
		min-width: 65px;
	}
	.item-subtotal {
		width: 100%;
		display: flex;
		justify-content: space-between;
		align-items: center;
	}
	.item-subtotal h3 {
		margin-bottom: 0;
	}
	.cart-actions {
		align-items: flex-start;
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
				Books </a> <a href="${pageContext.request.contextPath}/wishlist/view">
				Wishlist </a> <a
				href="${pageContext.request.contextPath}/orders/my-orders"> My
				Orders </a> <a href="${pageContext.request.contextPath}/auth/logout">
				Logout </a>

		</div>

	</nav>


	<!-- PAGE HEADER -->

	<section class="page-header">

		<h1>My Shopping Cart</h1>

		<p>Review your selected books before placing your order.</p>

	</section>


	<!-- MAIN CONTENT -->

	<div class="container">

		<%-- Success Message --%>
		<c:if test="${not empty successMessage}">

			<div class="alert success">${successMessage}</div>

		</c:if>


		<%-- Error Message --%>
		<c:if test="${not empty errorMessage}">

			<div class="alert error">${errorMessage}</div>

		</c:if>


		<%-- Check Whether Cart Is Empty --%>

		<c:choose>

			<%-- EMPTY CART --%>

			<c:when test="${empty cartItems}">

				<div class="empty-cart">

					<div class="empty-icon">🛒</div>

					<h2>Your Cart is Empty</h2>

					<p>You haven't added any books to your cart yet. Explore our
						collection and find your next favourite book.</p>

					<a href="${pageContext.request.contextPath}/books/list"
						class="shop-btn"> Explore Books </a>

				</div>

			</c:when>


			<%-- CART CONTAINS ITEMS --%>

			<c:otherwise>

				<div class="cart-layout">


					<!-- CART ITEMS -->

					<section class="cart-section">

						<h2 class="section-title">Cart Items</h2>


						<c:forEach var="item" items="${cartItems}">

							<div class="cart-item">


								<!-- BOOK ICON -->

								<div class="book-icon">📚</div>


								<!-- BOOK DETAILS -->

								<div class="book-info">

									<h3>${item.bookTitle}</h3>

									<p>Book ID: ${item.bookId}</p>

									<div class="book-price">₹${item.price}</div>


									<!-- UPDATE QUANTITY -->

									<form class="quantity-form"
										action="${pageContext.request.contextPath}/cart/update"
										method="post">

										<input type="hidden" name="cartItemId"
											value="${item.cartItemId}"> <input type="number"
											name="quantity" value="${item.quantity}" min="1" required>

										<button type="submit" class="update-btn">Update</button>

									</form>

								</div>


								<!-- SUBTOTAL AND REMOVE -->

								<div class="item-subtotal">

									<h3>₹${item.subtotal}</h3>

									<form class="remove-form"
										action="${pageContext.request.contextPath}/cart/remove"
										method="post"
										onsubmit="return confirm('Are you sure you want to remove this book?');">

										<input type="hidden" name="cartItemId"
											value="${item.cartItemId}">

										<button type="submit">Remove</button>

									</form>

								</div>

							</div>

						</c:forEach>


						<!-- CART ACTIONS -->

						<div class="cart-actions">

							<a href="${pageContext.request.contextPath}/books/list"
								class="continue-btn"> ← Continue Shopping </a>


							<form action="${pageContext.request.contextPath}/cart/clear"
								method="post"
								onsubmit="return confirm('Are you sure you want to clear your entire cart?');">

								<button type="submit" class="clear-btn">Clear Cart</button>

							</form>

						</div>

					</section>


					<!-- ORDER SUMMARY -->

					<aside class="summary-section">

						<h2>Order Summary</h2>


						<div class="summary-row">

							<span>Subtotal</span> <strong> ₹${cartTotal} </strong>

						</div>


						<div class="summary-row">

							<span>Delivery Charges</span> <strong>Free</strong>

						</div>


						<div class="summary-row">

							<span>Payment Method</span> <strong>Cash on Delivery</strong>

						</div>


						<div class="summary-row summary-total">

							<span>Total Amount</span> <strong> ₹${cartTotal} </strong>

						</div>


						<!-- PLACE ORDER -->

						<form action="${pageContext.request.contextPath}/orders/place"
							method="post"
							onsubmit="return confirm('Are you sure you want to place this order?');">

							<button type="submit" class="checkout-btn">Place Order</button>

						</form>


						<p class="checkout-note">Your order will be processed
							securely.</p>

					</aside>


				</div>

			</c:otherwise>

		</c:choose>

	</div>


	<!-- FOOTER -->

	<footer class="footer">

		<p>© 2026 BookSpace – Online Bookstore Management Platform. All
			Rights Reserved.</p>

	</footer>


</body>
</html>