<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Wishlist | BookSpace</title>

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
	margin-bottom: 25px;
	flex-wrap: wrap;
	gap: 12px;
}

.section-heading h2 {
	font-size: 23px;
}

.count-badge {
	background: #dbeafe;
	color: #1d4ed8;
	padding: 9px 16px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: bold;
}

/* WISHLIST GRID */
.wishlist-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 25px;
}

/* BOOK CARD */
.book-card {
	background: white;
	border-radius: 14px;
	overflow: hidden;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
	transition: 0.3s;
}

.book-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.10);
}

/* BOOK COVER */
.book-cover {
	height: 175px;
	background: linear-gradient(135deg, #dbeafe, #bfdbfe);
	display: flex;
	justify-content: center;
	align-items: center;
	font-size: 65px;
}

/* BOOK DETAILS */
.book-details {
	padding: 22px;
}

.book-details h3 {
	font-size: 18px;
	color: #172554;
	margin-bottom: 12px;
	line-height: 1.4;
	min-height: 45px;
	overflow-wrap: anywhere;
}

.book-isbn {
	font-size: 13px;
	color: #64748b;
	margin-bottom: 12px;
}

.book-price {
	color: #2563eb;
	font-size: 21px;
	font-weight: bold;
	margin-bottom: 15px;
}

/* STOCK BADGES */
.stock-badge {
	display: inline-block;
	padding: 7px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: bold;
	margin-bottom: 18px;
}

.available {
	background: #dcfce7;
	color: #166534;
}

.out-stock {
	background: #fee2e2;
	color: #991b1b;
}

/* ACTION BUTTONS */
.action-buttons {
	display: flex;
	gap: 10px;
	flex-wrap: wrap;
}

.btn {
	border: none;
	padding: 11px 14px;
	border-radius: 7px;
	cursor: pointer;
	font-size: 13px;
	font-weight: bold;
	text-decoration: none;
	text-align: center;
	transition: 0.3s;
}

.cart-btn {
	background: #2563eb;
	color: white;
	flex: 1;
}

.cart-btn:hover {
	background: #1d4ed8;
}

.remove-btn {
	background: #fee2e2;
	color: #dc2626;
}

.remove-btn:hover {
	background: #fecaca;
}

.disabled-btn {
	background: #e2e8f0;
	color: #64748b;
	cursor: not-allowed;
	flex: 1;
}

/* WISHLIST ACTIONS */
.wishlist-actions {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: 30px;
	padding: 22px;
	background: white;
	border-radius: 12px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.04);
	flex-wrap: wrap;
	gap: 15px;
}

.continue-btn {
	color: #2563eb;
	text-decoration: none;
	font-weight: bold;
	font-size: 14px;
}

.continue-btn:hover {
	text-decoration: underline;
}

.clear-btn {
	background: #fee2e2;
	color: #dc2626;
}

.clear-btn:hover {
	background: #fecaca;
}

/* EMPTY WISHLIST */
.empty-wishlist {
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

.empty-wishlist h2 {
	font-size: 25px;
	margin-bottom: 12px;
}

.empty-wishlist p {
	color: #64748b;
	margin-bottom: 25px;
	font-size: 14px;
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

/* RESPONSIVE */
@media ( max-width : 950px) {
	.wishlist-grid {
		grid-template-columns: repeat(2, 1fr);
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
		font-size: 26px;
	}
	.container {
		width: 92%;
		margin: 25px auto;
	}
	.wishlist-grid {
		grid-template-columns: 1fr;
	}
	.wishlist-actions {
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
				Books </a> <a href="${pageContext.request.contextPath}/cart/view">
				My Cart </a> <a
				href="${pageContext.request.contextPath}/orders/my-orders"> My
				Orders </a> <a href="${pageContext.request.contextPath}/auth/logout">
				Logout </a>

		</div>

	</nav>


	<!-- PAGE HEADER -->

	<section class="page-header">

		<h1>My Wishlist ❤️</h1>

		<p>Keep your favourite books in one place and read them whenever
			you want.</p>

	</section>


	<!-- MAIN CONTENT -->

	<div class="container">


		<!-- SUCCESS MESSAGE -->

		<c:if test="${not empty successMessage}">

			<div class="message success">${successMessage}</div>

		</c:if>


		<!-- ERROR MESSAGE -->

		<c:if test="${not empty errorMessage}">

			<div class="message error">${errorMessage}</div>

		</c:if>


		<!-- SECTION HEADING -->

		<div class="section-heading">

			<h2>Your Favourite Books</h2>

			<span class="count-badge"> ${wishlistCount} Items </span>

		</div>


		<!-- WISHLIST CONTENT -->

		<c:choose>

			<%-- Wishlist contains books --%>

			<c:when test="${not empty wishlistItems}">

				<div class="wishlist-grid">

					<c:forEach var="item" items="${wishlistItems}">

						<div class="book-card">


							<!-- BOOK COVER -->

							<div class="book-cover">📚</div>


							<!-- BOOK DETAILS -->

							<div class="book-details">

								<h3>${item.bookTitle}</h3>

								<p class="book-isbn">ISBN: ${item.isbn}</p>

								<div class="book-price">₹${item.price}</div>


								<!-- STOCK STATUS -->

								<c:choose>

									<c:when test="${item.stock > 0}">

										<span class="stock-badge available"> ✓ Available </span>

									</c:when>

									<c:otherwise>

										<span class="stock-badge out-stock"> Out of Stock </span>

									</c:otherwise>

								</c:choose>


								<!-- ACTION BUTTONS -->

								<div class="action-buttons">


									<!-- MOVE TO CART -->

									<c:choose>

										<c:when test="${item.stock > 0}">

											<form method="post"
												action="${pageContext.request.contextPath}/wishlist/move-to-cart/${item.bookId}"
												style="flex: 1;">

												<button type="submit" class="btn cart-btn">Move to
													Cart</button>

											</form>

										</c:when>

										<c:otherwise>

											<button type="button" class="btn disabled-btn" disabled>
												Unavailable</button>

										</c:otherwise>

									</c:choose>


									<!-- REMOVE FROM WISHLIST -->

									<form method="post"
										action="${pageContext.request.contextPath}/wishlist/remove/${item.bookId}"
										onsubmit="return confirm('Are you sure you want to remove this book from your wishlist?');">

										<button type="submit" class="btn remove-btn">Remove</button>

									</form>


								</div>

							</div>

						</div>

					</c:forEach>

				</div>


				<!-- WISHLIST ACTIONS -->

				<div class="wishlist-actions">


					<a href="${pageContext.request.contextPath}/books/list"
						class="continue-btn"> ← Continue Shopping </a>


					<form method="post"
						action="${pageContext.request.contextPath}/wishlist/clear"
						onsubmit="return confirm('Are you sure you want to clear your wishlist?');">

						<button type="submit" class="btn clear-btn">Clear
							Wishlist</button>

					</form>


				</div>

			</c:when>


			<%-- Wishlist is empty --%>

			<c:otherwise>

				<div class="empty-wishlist">

					<div class="empty-icon">❤️</div>

					<h2>Your Wishlist is Empty!</h2>

					<p>You haven't added any favourite books yet. Explore our
						collection and save the books you love.</p>

					<a href="${pageContext.request.contextPath}/books/list"
						class="shop-btn"> Explore Books </a>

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