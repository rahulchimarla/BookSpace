<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | BookSpace</title>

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

/* SIDEBAR */
.sidebar {
	width: 260px;
	height: 100vh;
	position: fixed;
	top: 0;
	left: 0;
	background: #172554;
	padding: 25px 18px;
	overflow-y: auto;
	z-index: 100;
}

.brand {
	text-align: center;
	padding: 10px 0 30px;
	border-bottom: 1px solid rgba(255, 255, 255, 0.15);
	margin-bottom: 25px;
}

.brand h2 {
	font-size: 25px;
	color: #fbbf24;
}

.brand p {
	color: #cbd5e1;
	font-size: 11px;
	margin-top: 7px;
	letter-spacing: 1px;
}

.menu-title {
	color: #94a3b8;
	font-size: 11px;
	font-weight: bold;
	letter-spacing: 1.5px;
	padding: 10px 12px;
	margin-bottom: 8px;
}

.sidebar a {
	display: block;
	color: #cbd5e1;
	padding: 13px 14px;
	text-decoration: none;
	border-radius: 8px;
	margin-bottom: 7px;
	font-size: 14px;
	transition: 0.3s;
}

.sidebar a:hover, .sidebar a.active {
	background: #2563eb;
	color: white;
}

.sidebar a.logout {
	background: #dc2626;
	color: white;
	margin-top: 25px;
}

.sidebar a.logout:hover {
	background: #b91c1c;
}

/* MAIN CONTENT */
.main-content {
	margin-left: 260px;
	padding: 30px;
}

/* TOPBAR */
.topbar {
	background: white;
	padding: 20px 25px;
	border-radius: 12px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
}

.topbar h2 {
	font-size: 22px;
	color: #172554;
}

.admin-profile {
	display: flex;
	align-items: center;
	gap: 12px;
}

.admin-avatar {
	width: 42px;
	height: 42px;
	border-radius: 50%;
	background: #dbeafe;
	color: #2563eb;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
	font-size: 18px;
}

.admin-info h4 {
	font-size: 14px;
	color: #172554;
}

.admin-info p {
	font-size: 12px;
	color: #64748b;
	margin-top: 4px;
}

/* DASHBOARD INTRO */
.dashboard-heading {
	margin-top: 35px;
	margin-bottom: 25px;
}

.dashboard-heading h1 {
	font-size: 27px;
	color: #172554;
	margin-bottom: 9px;
}

.dashboard-heading p {
	color: #64748b;
	font-size: 14px;
}

/* STATISTICS CARDS */
.cards {
	display: grid;
	grid-template-columns: repeat(5, 1fr);
	gap: 18px;
}

.card {
	background: white;
	padding: 23px 18px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
	transition: 0.3s;
	border-bottom: 3px solid #2563eb;
}

.card:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
}

.card-icon {
	width: 45px;
	height: 45px;
	background: #dbeafe;
	border-radius: 10px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 22px;
	margin-bottom: 18px;
}

.card h3 {
	color: #64748b;
	font-size: 13px;
	margin-bottom: 12px;
	font-weight: normal;
}

.card h1 {
	color: #172554;
	font-size: 30px;
}

/* CARD ACCENTS */
.card:nth-child(2) {
	border-bottom-color: #16a34a;
}

.card:nth-child(2) .card-icon {
	background: #dcfce7;
}

.card:nth-child(3) {
	border-bottom-color: #d97706;
}

.card:nth-child(3) .card-icon {
	background: #fef3c7;
}

.card:nth-child(4) {
	border-bottom-color: #9333ea;
}

.card:nth-child(4) .card-icon {
	background: #f3e8ff;
}

.card:nth-child(5) {
	border-bottom-color: #0891b2;
}

.card:nth-child(5) .card-icon {
	background: #cffafe;
}

/* QUICK ACTIONS */
.quick-actions {
	background: white;
	margin-top: 35px;
	padding: 28px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
}

.quick-actions h2 {
	font-size: 21px;
	margin-bottom: 8px;
}

.quick-actions p {
	color: #64748b;
	font-size: 13px;
	margin-bottom: 25px;
}

.action-grid {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 16px;
}

.action-card {
	border: 1px solid #e2e8f0;
	border-radius: 10px;
	padding: 20px 15px;
	text-decoration: none;
	transition: 0.3s;
	background: #ffffff;
}

.action-card:hover {
	border-color: #2563eb;
	background: #eff6ff;
	transform: translateY(-3px);
}

.action-icon {
	font-size: 28px;
	margin-bottom: 13px;
}

.action-card h3 {
	color: #172554;
	font-size: 14px;
	margin-bottom: 7px;
}

.action-card span {
	color: #64748b;
	font-size: 12px;
}

/* FOOTER */
.footer {
	text-align: center;
	color: #94a3b8;
	font-size: 13px;
	margin-top: 35px;
	padding: 20px;
}

/* RESPONSIVE DESIGN */
@media ( max-width : 1200px) {
	.cards {
		grid-template-columns: repeat(3, 1fr);
	}
	.action-grid {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 800px) {
	.sidebar {
		width: 100%;
		height: auto;
		position: relative;
		padding: 15px;
	}
	.brand {
		padding-bottom: 15px;
		margin-bottom: 10px;
	}
	.menu-title {
		display: none;
	}
	.sidebar a {
		display: inline-block;
		margin: 4px;
		padding: 10px;
		font-size: 12px;
	}
	.sidebar a.logout {
		margin-top: 4px;
	}
	.main-content {
		margin-left: 0;
		padding: 20px;
	}
}

@media ( max-width : 550px) {
	.cards {
		grid-template-columns: repeat(2, 1fr);
	}
	.action-grid {
		grid-template-columns: 1fr;
	}
	.dashboard-heading h1 {
		font-size: 23px;
	}
	.topbar {
		padding: 17px;
	}
}
</style>

</head>

<body>


	<!-- SIDEBAR -->

	<aside class="sidebar">

		<div class="brand">

			<h2>BookSpace</h2>

			<p>ADMINISTRATION PANEL</p>

		</div>


		<div class="menu-title">MAIN MENU</div>


		<a href="${pageContext.request.contextPath}/admin/dashboard"
			class="active"> 🏠 Dashboard </a> <a
			href="${pageContext.request.contextPath}/books/list"> 📚 View
			Books </a> <a href="${pageContext.request.contextPath}/books/add"> ➕
			Add New Book </a> <a
			href="${pageContext.request.contextPath}/authors/list"> ✍️ Manage
			Authors </a> <a href="${pageContext.request.contextPath}/categories/list">
			📂 Manage Categories </a> <a
			href="${pageContext.request.contextPath}/users/list"> 👥 Manage
			Users </a>


		<div class="menu-title">STORE MANAGEMENT</div>


		<a href="${pageContext.request.contextPath}/admin/orders"> 📦
			Manage Orders </a> <a
			href="${pageContext.request.contextPath}/admin/payments"> 💳
			Manage Payments </a> <a
			href="${pageContext.request.contextPath}/admin/inventory"> 📊
			Manage Inventory </a> <a
			href="${pageContext.request.contextPath}/admin/reviews"> ⭐ Manage
			Reviews </a>


		<div class="menu-title">ACCOUNT</div>


		<a href="${pageContext.request.contextPath}/auth/logout"
			class="logout"> 🚪 Logout </a>


	</aside>


	<!-- MAIN CONTENT -->

	<main class="main-content">


		<!-- TOPBAR -->

		<header class="topbar">

			<h2>Admin Dashboard</h2>


			<div class="admin-profile">

				<div class="admin-avatar">A</div>


				<div class="admin-info">

					<h4>Welcome, ${sessionScope.userName}</h4>

					<p>Administrator</p>

				</div>

			</div>

		</header>


		<!-- DASHBOARD INTRO -->

		<section class="dashboard-heading">

			<h1>Dashboard Overview 👋</h1>

			<p>Welcome to BookSpace. Manage your bookstore from one place.</p>

		</section>


		<!-- STATISTICS -->

		<section class="cards">


			<div class="card">

				<div class="card-icon">📚</div>

				<h3>Total Books</h3>

				<h1>${totalBooks}</h1>

			</div>


			<div class="card">

				<div class="card-icon">✍️</div>

				<h3>Total Authors</h3>

				<h1>${totalAuthors}</h1>

			</div>


			<div class="card">

				<div class="card-icon">📂</div>

				<h3>Total Categories</h3>

				<h1>${totalCategories}</h1>

			</div>


			<div class="card">

				<div class="card-icon">👥</div>

				<h3>Total Customers</h3>

				<h1>${totalUsers}</h1>

			</div>


			<div class="card">

				<div class="card-icon">📦</div>

				<h3>Total Orders</h3>

				<h1>${totalOrders}</h1>

			</div>


		</section>


		<!-- QUICK ACTIONS -->

		<section class="quick-actions">

			<h2>Quick Actions</h2>

			<p>Quickly access important bookstore management operations.</p>


			<div class="action-grid">


				<a href="${pageContext.request.contextPath}/books/add"
					class="action-card">

					<div class="action-icon">📚</div>

					<h3>Add New Book</h3> <span>Add a new book to your store.</span>

				</a> <a href="${pageContext.request.contextPath}/authors/add"
					class="action-card">

					<div class="action-icon">✍️</div>

					<h3>Add Author</h3> <span>Register a new book author.</span>

				</a> <a href="${pageContext.request.contextPath}/categories/add"
					class="action-card">

					<div class="action-icon">📂</div>

					<h3>Add Category</h3> <span>Create a new book category.</span>

				</a> <a href="${pageContext.request.contextPath}/users/list"
					class="action-card">

					<div class="action-icon">👥</div>

					<h3>View Customers</h3> <span>Manage registered customers.</span>

				</a> <a href="${pageContext.request.contextPath}/admin/orders"
					class="action-card">

					<div class="action-icon">📦</div>

					<h3>Manage Orders</h3> <span>View and manage customer
						orders.</span>

				</a> <a href="${pageContext.request.contextPath}/admin/payments"
					class="action-card">

					<div class="action-icon">💳</div>

					<h3>Manage Payments</h3> <span>View payment information.</span>

				</a> <a href="${pageContext.request.contextPath}/admin/inventory"
					class="action-card">

					<div class="action-icon">📊</div>

					<h3>Manage Inventory</h3> <span>Monitor and update book
						stock.</span>

				</a> <a href="${pageContext.request.contextPath}/admin/reviews"
					class="action-card">

					<div class="action-icon">⭐</div>

					<h3>Manage Reviews</h3> <span>Review customer feedback.</span>

				</a>


			</div>

		</section>


		<!-- FOOTER -->

		<footer class="footer"> © 2026 BookSpace – Online Bookstore
			Management Platform. All Rights Reserved. </footer>


	</main>


</body>

</html>