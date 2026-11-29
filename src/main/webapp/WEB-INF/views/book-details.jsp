<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>${book.title} | BookSpace</title>

<style>
:root {
    --navy: #172554;
    --blue: #2563EB;
    --light: #F8FAFC;
    --gold: #FBBF24;
    --text: #1E293B;
    --muted: #64748B;
    --border: #E2E8F0;
    --green: #15803D;
    --red: #DC2626;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: var(--light);
    color: var(--text);
}

/* NAVBAR */

.navbar {
    background: var(--navy);
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    color: white;
    font-size: 25px;
    font-weight: bold;
    text-decoration: none;
}

.logo span {
    color: var(--gold);
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 22px;
    flex-wrap: wrap;
}

.nav-links a {
    color: white;
    text-decoration: none;
    font-size: 14px;
}

.nav-links a:hover {
    color: var(--gold);
}

/* PAGE */

.page-container {
    max-width: 1150px;
    margin: 35px auto;
    padding: 0 20px;
}

.breadcrumb {
    color: var(--muted);
    font-size: 14px;
    margin-bottom: 22px;
}

.breadcrumb a {
    color: var(--blue);
    text-decoration: none;
}

/* BOOK DETAILS */

.book-card {
    background: white;
    border-radius: 16px;
    padding: 35px;
    display: grid;
    grid-template-columns: 300px 1fr;
    gap: 40px;
    box-shadow: 0 5px 25px rgba(15, 23, 42, 0.06);
}

.book-cover {
    min-height: 380px;
    background: linear-gradient(145deg, #172554, #2563EB);
    border-radius: 14px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    color: white;
    padding: 25px;
    text-align: center;
}

.book-icon {
    font-size: 90px;
    margin-bottom: 25px;
}

.cover-title {
    font-size: 22px;
    font-weight: bold;
    line-height: 1.4;
    overflow-wrap: anywhere;
}

.cover-label {
    color: #CBD5E1;
    font-size: 12px;
    margin-top: 20px;
    letter-spacing: 2px;
}

.book-info {
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.book-info h1 {
    color: var(--navy);
    font-size: 30px;
    line-height: 1.3;
    margin-bottom: 12px;
    overflow-wrap: anywhere;
}

.book-id {
    color: var(--muted);
    font-size: 13px;
    margin-bottom: 18px;
}

.price {
    font-size: 30px;
    font-weight: bold;
    color: var(--blue);
    margin: 15px 0;
}

.stock {
    display: inline-block;
    width: fit-content;
    padding: 8px 14px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: bold;
    margin-bottom: 22px;
}

.in-stock {
    background: #DCFCE7;
    color: #166534;
}

.out-stock {
    background: #FEE2E2;
    color: #991B1B;
}

.book-description {
    margin: 15px 0;
}

.book-description h3 {
    color: var(--navy);
    font-size: 17px;
    margin-bottom: 9px;
}

.book-description p {
    color: var(--muted);
    line-height: 1.8;
    overflow-wrap: anywhere;
}

.book-meta {
    margin-top: 18px;
    border-top: 1px solid var(--border);
}

.meta-row {
    display: flex;
    padding: 13px 0;
    border-bottom: 1px solid var(--border);
    gap: 15px;
}

.meta-label {
    width: 125px;
    color: var(--muted);
    font-weight: bold;
    font-size: 14px;
}

.meta-value {
    color: var(--text);
    font-size: 14px;
    overflow-wrap: anywhere;
}

/* BUTTONS */

.buttons {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 25px;
}

.btn {
    display: inline-block;
    padding: 12px 20px;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    font-weight: bold;
    text-decoration: none;
    cursor: pointer;
    transition: 0.2s;
}

.btn:hover {
    transform: translateY(-2px);
    opacity: 0.9;
}

.back-btn {
    background: #E2E8F0;
    color: var(--navy);
}

.add-btn {
    background: var(--green);
    color: white;
}

.wishlist-btn {
    background: #FCE7F3;
    color: #BE185D;
}

/* MESSAGES */

.message {
    padding: 14px 18px;
    border-radius: 8px;
    margin-bottom: 15px;
    font-size: 14px;
}

.success {
    background: #DCFCE7;
    color: #166534;
}

.error {
    background: #FEE2E2;
    color: #991B1B;
}

/* REVIEW SECTION */

.review-section {
    margin-top: 40px;
}

.section-heading {
    color: var(--navy);
    font-size: 25px;
    margin-bottom: 22px;
}

.rating-summary {
    background: white;
    border-radius: 14px;
    padding: 28px;
    text-align: center;
    box-shadow: 0 4px 20px rgba(15, 23, 42, 0.05);
    margin-bottom: 30px;
}

.rating-summary h3 {
    color: var(--navy);
    margin-bottom: 12px;
}

.stars {
    color: #F59E0B;
    font-size: 25px;
    letter-spacing: 3px;
    margin: 10px 0;
}

.rating-number {
    font-size: 32px;
    font-weight: bold;
    color: var(--navy);
}

.rating-count {
    color: var(--muted);
    margin-top: 8px;
    font-size: 14px;
}

/* REVIEW CARDS */

.feedback-heading {
    color: var(--navy);
    font-size: 21px;
    margin-bottom: 18px;
}

.review-card {
    background: white;
    padding: 22px;
    border-radius: 12px;
    border: 1px solid var(--border);
    margin-bottom: 16px;
}

.review-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
}

.review-header strong {
    color: var(--navy);
    font-size: 15px;
}

.review-card .stars {
    font-size: 17px;
    margin: 10px 0;
}

.review-text {
    color: var(--muted);
    line-height: 1.7;
    margin: 12px 0;
    overflow-wrap: anywhere;
}

.review-date {
    color: #94A3B8;
    font-size: 12px;
}

.review-actions {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
    margin-top: 16px;
}

.edit-btn {
    background: #DBEAFE;
    color: #1D4ED8;
}

.delete-btn {
    background: #FEE2E2;
    color: #B91C1C;
}

/* REVIEW FORM */

.review-form {
    background: white;
    padding: 28px;
    border-radius: 14px;
    border: 1px solid var(--border);
    margin-top: 28px;
}

.review-form h3 {
    color: var(--navy);
    margin-bottom: 20px;
}

.review-form label {
    display: block;
    font-weight: bold;
    font-size: 14px;
    margin: 17px 0 8px;
}

.review-form select,
.review-form textarea {
    width: 100%;
    padding: 13px;
    border: 1px solid #CBD5E1;
    border-radius: 8px;
    font-size: 14px;
    font-family: Arial, sans-serif;
}

.review-form select:focus,
.review-form textarea:focus {
    outline: none;
    border-color: var(--blue);
}

.review-form textarea {
    min-height: 120px;
    resize: vertical;
}

.submit-btn {
    background: var(--blue);
    color: white;
    margin-top: 18px;
}

.login-message {
    text-align: center;
    background: white;
    padding: 22px;
    border-radius: 10px;
    margin-top: 25px;
    color: var(--muted);
}

.login-message a {
    color: var(--blue);
    font-weight: bold;
    text-decoration: none;
}

/* FOOTER */

.footer {
    background: var(--navy);
    color: #CBD5E1;
    text-align: center;
    padding: 22px;
    margin-top: 60px;
    font-size: 13px;
}

/* RESPONSIVE */

@media (max-width: 750px) {

    .navbar {
        padding: 18px 5%;
    }

    .nav-links {
        gap: 14px;
    }

    .book-card {
        grid-template-columns: 1fr;
        padding: 22px;
        gap: 25px;
    }

    .book-cover {
        min-height: 260px;
    }

    .book-info h1 {
        font-size: 25px;
    }

    .meta-row {
        flex-wrap: wrap;
    }

    .page-container {
        margin-top: 22px;
    }
}

</style>
</head>

<body>

<!-- NAVBAR -->

<nav class="navbar">

    <a href="${pageContext.request.contextPath}/home"
       class="logo">
        Book<span>Space</span>
    </a>

    <div class="nav-links">

        <a href="${pageContext.request.contextPath}/home">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/books/list">
            Browse Books
        </a>

        <c:if test="${sessionScope.userRole == 'USER'}">
            <a href="${pageContext.request.contextPath}/cart/view">
                My Cart
            </a>

            <a href="${pageContext.request.contextPath}/wishlist/view">
                Wishlist
            </a>
        </c:if>

        <c:if test="${sessionScope.userRole == 'ADMIN'}">
            <a href="${pageContext.request.contextPath}/admin/dashboard">
                Dashboard
            </a>
        </c:if>

        <c:if test="${not empty sessionScope.userId}">
            <a href="${pageContext.request.contextPath}/auth/logout">
                Logout
            </a>
        </c:if>

        <c:if test="${empty sessionScope.userId}">
            <a href="${pageContext.request.contextPath}/auth/login">
                Login
            </a>
        </c:if>

    </div>

</nav>


<main class="page-container">

    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        &nbsp; / &nbsp;
        <a href="${pageContext.request.contextPath}/books/list">
            Books
        </a>
        &nbsp; / &nbsp;
        Book Details
    </div>


    <!-- BOOK DETAILS -->

    <section class="book-card">

        <div class="book-cover">

            <div class="book-icon">📚</div>

            <div class="cover-title">
                <c:out value="${book.title}" />
            </div>

            <div class="cover-label">
                BOOKSPACE COLLECTION
            </div>

        </div>


        <div class="book-info">

            <div class="book-id">
                BOOK ID:
                <c:out value="${book.bookId}" />
            </div>

            <h1>
                <c:out value="${book.title}" />
            </h1>

            <div class="price">
                ₹<c:out value="${book.price}" />
            </div>


            <c:choose>

                <c:when test="${book.stock > 0}">
                    <span class="stock in-stock">
                        ✓ In Stock — ${book.stock} available
                    </span>
                </c:when>

                <c:otherwise>
                    <span class="stock out-stock">
                        Currently Out of Stock
                    </span>
                </c:otherwise>

            </c:choose>


            <div class="book-description">

                <h3>About This Book</h3>

                <p>
                    <c:out value="${book.description}" />
                </p>

            </div>


            <div class="book-meta">

                <div class="meta-row">
                    <span class="meta-label">ISBN</span>
                    <span class="meta-value">
                        <c:out value="${book.isbn}" />
                    </span>
                </div>

                <div class="meta-row">
                    <span class="meta-label">Author ID</span>
                    <span class="meta-value">
                        <c:out value="${book.authorId}" />
                    </span>
                </div>

                <div class="meta-row">
                    <span class="meta-label">Category ID</span>
                    <span class="meta-value">
                        <c:out value="${book.categoryId}" />
                    </span>
                </div>

                <div class="meta-row">
                    <span class="meta-label">Available Stock</span>
                    <span class="meta-value">
                        <c:out value="${book.stock}" />
                    </span>
                </div>

            </div>


            <!-- BOOK ACTIONS -->

            <div class="buttons">

                <a href="${pageContext.request.contextPath}/books/list"
                   class="btn back-btn">
                    ← Back to Books
                </a>


                <c:if test="${sessionScope.userRole == 'ADMIN'}">

                    <a href="${pageContext.request.contextPath}/books/add"
                       class="btn add-btn">
                        + Add New Book
                    </a>

                </c:if>


                <c:if test="${sessionScope.userRole == 'USER'}">

                    <form
                        action="${pageContext.request.contextPath}/wishlist/add/${book.bookId}"
                        method="post">

                        <button type="submit"
                                class="btn wishlist-btn">
                            ♡ Add to Wishlist
                        </button>

                    </form>

                </c:if>

            </div>

        </div>

    </section>


    <!-- CUSTOMER REVIEWS -->

    <section class="review-section">

        <h2 class="section-heading">
            Customer Reviews & Ratings
        </h2>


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


        <!-- AVERAGE RATING -->

        <div class="rating-summary">

            <h3>Overall Customer Rating</h3>

            <div class="stars">

                <c:choose>

                    <c:when test="${averageRating >= 4.5}">
                        ★★★★★
                    </c:when>

                    <c:when test="${averageRating >= 3.5}">
                        ★★★★☆
                    </c:when>

                    <c:when test="${averageRating >= 2.5}">
                        ★★★☆☆
                    </c:when>

                    <c:when test="${averageRating >= 1.5}">
                        ★★☆☆☆
                    </c:when>

                    <c:when test="${averageRating >= 0.5}">
                        ★☆☆☆☆
                    </c:when>

                    <c:otherwise>
                        ☆☆☆☆☆
                    </c:otherwise>

                </c:choose>

            </div>

            <div class="rating-number">

                <c:out value="${averageRating}" /> / 5

            </div>

            <div class="rating-count">

                Based on
                <strong>
                    <c:out value="${reviewCount}" />
                </strong>
                customer reviews

            </div>

        </div>


        <!-- CHECK EXISTING CUSTOMER REVIEW -->

        <c:set var="hasUserReview" value="false" />

        <c:forEach var="review" items="${reviews}">

            <c:if test="${sessionScope.userId != null
                and review.userId == sessionScope.userId}">

                <c:set var="hasUserReview" value="true" />

            </c:if>

        </c:forEach>


        <!-- DISPLAY CUSTOMER FEEDBACK -->

        <h3 class="feedback-heading">
            Customer Feedback
        </h3>


        <c:choose>

            <c:when test="${not empty reviews}">

                <c:forEach var="review" items="${reviews}">

                    <div class="review-card">

                        <div class="review-header">

                            <strong>
                                Customer #
                                <c:out value="${review.userId}" />
                            </strong>

                            <span class="review-date">
                                Posted:
                                <c:out value="${review.createdAt}" />
                            </span>

                        </div>


                        <div class="stars">

                            <c:choose>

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

                        </div>


                        <p class="review-text">
                            <c:out value="${review.reviewText}" />
                        </p>


                        <!-- CUSTOMER REVIEW ACTIONS -->

                        <c:if test="${sessionScope.userId != null
                            and review.userId == sessionScope.userId
                            and sessionScope.userRole == 'USER'}">

                            <div class="review-actions">

                                <a href="${pageContext.request.contextPath}/reviews/edit/${review.reviewId}"
                                   class="btn edit-btn">
                                    Edit Review
                                </a>


                                <form
                                    action="${pageContext.request.contextPath}/reviews/delete/${review.reviewId}"
                                    method="post"
                                    onsubmit="return confirm('Are you sure you want to delete this review?');">

                                    <input type="hidden"
                                           name="bookId"
                                           value="${book.bookId}">

                                    <button type="submit"
                                            class="btn delete-btn">
                                        Delete Review
                                    </button>

                                </form>

                            </div>

                        </c:if>

                    </div>

                </c:forEach>

            </c:when>


            <c:otherwise>

                <div class="review-card">
                    <p class="review-text">
                        No reviews available for this book yet.
                        Be the first to review!
                    </p>
                </div>

            </c:otherwise>

        </c:choose>


        <!-- ADD REVIEW FORM -->

        <c:if test="${sessionScope.userRole == 'USER'}">

            <c:choose>

                <c:when test="${not hasUserReview}">

                    <div class="review-form">

                        <h3>Write Your Review</h3>

                        <form
                            action="${pageContext.request.contextPath}/reviews/add"
                            method="post">

                            <input type="hidden"
                                   name="bookId"
                                   value="${book.bookId}">


                            <label>Select Rating</label>

                            <select name="rating" required>

                                <option value="">
                                    Choose Rating
                                </option>

                                <option value="5">
                                    5 - Excellent
                                </option>

                                <option value="4">
                                    4 - Very Good
                                </option>

                                <option value="3">
                                    3 - Good
                                </option>

                                <option value="2">
                                    2 - Average
                                </option>

                                <option value="1">
                                    1 - Poor
                                </option>

                            </select>


                            <label>Your Review</label>

                            <textarea
                                name="reviewText"
                                maxlength="2000"
                                placeholder="Share your experience about this book..."></textarea>


                            <button type="submit"
                                    class="btn submit-btn">
                                Submit Review
                            </button>

                        </form>

                    </div>

                </c:when>


                <c:otherwise>

                    <div class="login-message">
                        You have already reviewed this book.
                        You can edit or delete your review above.
                    </div>

                </c:otherwise>

            </c:choose>

        </c:if>


        <!-- GUEST LOGIN MESSAGE -->

        <c:if test="${empty sessionScope.userId}">

            <div class="login-message">

                Please
                <a href="${pageContext.request.contextPath}/auth/login">
                    Login
                </a>
                as a customer to write a review.

            </div>

        </c:if>

    </section>

</main>


<!-- FOOTER -->

<footer class="footer">

    © 2026 BookSpace – Online Bookstore Management Platform.
    All Rights Reserved.

</footer>

</body>
</html>