<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BookSpace | Discover Your Next Read</title>

<style>

/* =========================
   GLOBAL STYLES
========================= */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #faf9f6;
	color: #1e293b;
	line-height: 1.6;
}

a {
	text-decoration: none;
}

/* =========================
   NAVBAR
========================= */
.navbar {
	background: #172554;
	color: white;
	padding: 18px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.logo {
	font-size: 26px;
	font-weight: 800;
	letter-spacing: 0.5px;
}

.logo span {
	color: #fbbf24;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 28px;
}

.nav-links a {
	color: white;
	font-size: 14px;
	font-weight: 600;
	transition: 0.3s;
}

.nav-links a:hover {
	color: #fbbf24;
}

.nav-register {
	background: #fbbf24;
	color: #172554 !important;
	padding: 10px 20px;
	border-radius: 6px;
}

/* =========================
   HERO SECTION
========================= */
.hero {
	background: linear-gradient(120deg, #172554, #1e3a8a);
	color: white;
	padding: 85px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 40px;
	min-height: 420px;
}

.hero-content {
	max-width: 650px;
}

.hero-label {
	display: inline-block;
	background: rgba(255, 255, 255, 0.12);
	color: #fbbf24;
	padding: 8px 16px;
	border-radius: 30px;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 22px;
}

.hero h1 {
	font-size: 48px;
	line-height: 1.2;
	margin-bottom: 20px;
}

.hero h1 span {
	color: #fbbf24;
}

.hero p {
	color: #dbeafe;
	font-size: 16px;
	max-width: 530px;
	margin-bottom: 30px;
}

.hero-buttons {
	display: flex;
	gap: 15px;
	flex-wrap: wrap;
}

.primary-btn {
	background: #fbbf24;
	color: #172554;
	padding: 13px 25px;
	border-radius: 7px;
	font-weight: 700;
	transition: 0.3s;
}

.primary-btn:hover {
	background: #f59e0b;
	transform: translateY(-3px);
}

.secondary-btn {
	border: 1px solid white;
	color: white;
	padding: 12px 25px;
	border-radius: 7px;
	font-weight: 600;
	transition: 0.3s;
}

.secondary-btn:hover {
	background: white;
	color: #172554;
}

.hero-visual {
	width: 300px;
	height: 280px;
	border: 1px solid rgba(255, 255, 255, 0.2);
	background: rgba(255, 255, 255, 0.08);
	border-radius: 25px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 115px;
	flex-shrink: 0;
}

/* =========================
   SUCCESS MESSAGE
========================= */
.success-message {
	max-width: 600px;
	margin: 25px auto 0;
	padding: 14px 20px;
	background: #dcfce7;
	color: #166534;
	border: 1px solid #86efac;
	border-radius: 8px;
	text-align: center;
	font-weight: 600;
}

/* =========================
   SECTION COMMON
========================= */
.section-heading {
	text-align: center;
	margin-bottom: 45px;
}

.section-heading h2 {
	font-size: 32px;
	color: #172554;
	margin-bottom: 10px;
}

.section-heading p {
	color: #64748b;
	font-size: 15px;
}

/* =========================
   LOGIN SECTION
========================= */
.login-section {
	padding: 75px 8%;
}

.login-container {
	display: flex;
	justify-content: center;
	gap: 30px;
	flex-wrap: wrap;
}

.login-card {
	background: white;
	width: 350px;
	padding: 38px 30px;
	border-radius: 14px;
	border: 1px solid #e2e8f0;
	box-shadow: 0 8px 25px rgba(15, 23, 42, 0.05);
	text-align: center;
	transition: 0.3s;
}

.login-card:hover {
	transform: translateY(-8px);
	box-shadow: 0 15px 35px rgba(15, 23, 42, 0.12);
}

.card-icon {
	width: 75px;
	height: 75px;
	background: #eff6ff;
	border-radius: 18px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 35px;
	margin: 0 auto 22px;
}

.login-card h3 {
	color: #172554;
	font-size: 22px;
	margin-bottom: 12px;
}

.login-card p {
	color: #64748b;
	font-size: 14px;
	line-height: 1.8;
	min-height: 75px;
	margin-bottom: 25px;
}

.login-btn {
	display: block;
	padding: 13px;
	border-radius: 7px;
	background: #2563eb;
	color: white;
	font-weight: 700;
	transition: 0.3s;
}

.login-btn:hover {
	background: #1d4ed8;
}

.admin-btn {
	background: #172554;
}

.admin-btn:hover {
	background: #1e3a8a;
}

/* =========================
   FEATURES
========================= */
.features {
	background: #f1f5f9;
	padding: 65px 8%;
}

.feature-container {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 25px;
}

.feature-card {
	background: white;
	padding: 28px 22px;
	border-radius: 12px;
	text-align: center;
	border: 1px solid #e2e8f0;
}

.feature-icon {
	font-size: 35px;
	margin-bottom: 15px;
}

.feature-card h3 {
	color: #172554;
	margin-bottom: 10px;
}

.feature-card p {
	color: #64748b;
	font-size: 14px;
}

/* =========================
   REGISTER SECTION
========================= */
.register-section {
	text-align: center;
	padding: 55px 20px;
}

.register-section h2 {
	color: #172554;
	margin-bottom: 12px;
	font-size: 27px;
}

.register-section p {
	color: #64748b;
	margin-bottom: 22px;
}

.register-btn {
	display: inline-block;
	background: #172554;
	color: white;
	padding: 13px 28px;
	border-radius: 7px;
	font-weight: 600;
	transition: 0.3s;
}

.register-btn:hover {
	background: #2563eb;
}

/* =========================
   FOOTER
========================= */
.footer {
	background: #172554;
	color: white;
	padding: 35px 8%;
	text-align: center;
}

.footer h2 {
	margin-bottom: 10px;
}

.footer h2 span {
	color: #fbbf24;
}

.footer p {
	color: #cbd5e1;
	font-size: 13px;
	margin-top: 8px;
}

/* =========================
   RESPONSIVE DESIGN
========================= */
@media ( max-width : 850px) {
	.hero {
		flex-direction: column;
		text-align: center;
		padding: 65px 7%;
	}
	.hero-content {
		max-width: 100%;
	}
	.hero h1 {
		font-size: 38px;
	}
	.hero p {
		margin-left: auto;
		margin-right: auto;
	}
	.hero-buttons {
		justify-content: center;
	}
	.hero-visual {
		width: 220px;
		height: 200px;
		font-size: 85px;
	}
	.feature-container {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 600px) {
	.navbar {
		padding: 16px 5%;
		flex-direction: column;
		gap: 15px;
	}
	.nav-links {
		gap: 15px;
		flex-wrap: wrap;
		justify-content: center;
	}
	.hero h1 {
		font-size: 32px;
	}
	.section-heading h2 {
		font-size: 26px;
	}
	.feature-container {
		grid-template-columns: 1fr;
	}
	.login-card {
		width: 100%;
	}
}
</style>

</head>

<body>

	<!-- =========================
     NAVIGATION BAR
========================= -->

	<nav class="navbar">

		<div class="logo">
			📚 Book<span>Space</span>
		</div>

		<div class="nav-links">

			<a href="${pageContext.request.contextPath}/home">Home</a> <a
				href="${pageContext.request.contextPath}/auth/customer-login">
				Customer Login </a> <a
				href="${pageContext.request.contextPath}/auth/admin-login">
				Admin </a> <a class="nav-register"
				href="${pageContext.request.contextPath}/users/add"> Register </a>

		</div>

	</nav>


	<!-- =========================
     SUCCESS MESSAGE
========================= -->

	<c:if test="${not empty successMessage}">

		<div class="success-message">
			✓
			<c:out value="${successMessage}" />
		</div>

	</c:if>


	<!-- =========================
     HERO SECTION
========================= -->

	<section class="hero">

		<div class="hero-content">

			<div class="hero-label">YOUR NEXT CHAPTER STARTS HERE</div>

			<h1>
				Discover Stories.<br> Explore <span>New Worlds.</span>
			</h1>

			<p>Welcome to BookSpace, your online destination for discovering
				inspiring books, exploring new collections, and enjoying a wonderful
				reading experience.</p>

			<div class="hero-buttons">

				<a href="${pageContext.request.contextPath}/auth/customer-login"
					class="primary-btn"> Explore Books → </a> <a
					href="${pageContext.request.contextPath}/users/add"
					class="secondary-btn"> Create Account </a>

			</div>

		</div>

		<div class="hero-visual">📚</div>

	</section>


	<!-- =========================
     LOGIN SECTION
========================= -->

	<section class="login-section">

		<div class="section-heading">

			<h2>Welcome to BookSpace</h2>

			<p>Choose how you want to access the platform.</p>

		</div>

		<div class="login-container">

			<!-- ADMIN CARD -->

			<div class="login-card">

				<div class="card-icon">👨‍💼</div>

				<h3>Admin Portal</h3>

				<p>Manage books, authors, categories, customers, orders,
					payments, and inventory from one place.</p>

				<a class="login-btn admin-btn"
					href="${pageContext.request.contextPath}/auth/admin-login">
					Access Admin Dashboard → </a>

			</div>


			<!-- CUSTOMER CARD -->

			<div class="login-card">

				<div class="card-icon">👤</div>

				<h3>Customer Portal</h3>

				<p>Discover books, manage your shopping cart, create wishlists,
					place orders, and share reviews.</p>

				<a class="login-btn"
					href="${pageContext.request.contextPath}/auth/customer-login">
					Start Shopping → </a>

			</div>

		</div>

	</section>


	<!-- =========================
     FEATURES SECTION
========================= -->

	<section class="features">

		<div class="section-heading">

			<h2>Everything You Need</h2>

			<p>Enjoy a convenient and organized book shopping experience.</p>

		</div>

		<div class="feature-container">

			<div class="feature-card">

				<div class="feature-icon">📖</div>

				<h3>Explore Books</h3>

				<p>Browse books and discover your next favourite read.</p>

			</div>


			<div class="feature-card">

				<div class="feature-icon">🛒</div>

				<h3>Easy Shopping</h3>

				<p>Add books to your cart and manage your purchases easily.</p>

			</div>


			<div class="feature-card">

				<div class="feature-icon">⭐</div>

				<h3>Reviews & Ratings</h3>

				<p>Share your reading experience through reviews and ratings.</p>

			</div>

		</div>

	</section>


	<!-- =========================
     REGISTRATION SECTION
========================= -->

	<section class="register-section">

		<h2>Ready to Start Reading?</h2>

		<p>Join BookSpace and discover your next favourite book.</p>

		<a href="${pageContext.request.contextPath}/users/add"
			class="register-btn"> Create Your Account → </a>

	</section>


	<!-- =========================
     FOOTER
========================= -->

	<footer class="footer">

		<h2>
			📚 Book<span>Space</span>
		</h2>

		<p>Your Space. Your Stories. Your Books.</p>

		<p>© 2026 BookSpace – Online Bookstore Management Platform. All
			Rights Reserved.</p>

	</footer>

</body>
</html>