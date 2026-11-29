<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Explore Books | BookSpace</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f8fafc;
    color: #172554;
}

/* NAVBAR */

.navbar {
    background: #172554;
    padding: 17px 6%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: white;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    font-size: 26px;
    font-weight: 800;
    color: white;
    text-decoration: none;
}

.logo span {
    color: #fbbf24;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
}

.nav-links a {
    color: #e2e8f0;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    padding: 9px 12px;
    border-radius: 6px;
    transition: 0.3s;
}

.nav-links a:hover {
    background: #2563eb;
    color: white;
}

.welcome {
    color: #fbbf24;
    font-size: 13px;
    font-weight: 600;
    padding: 8px;
}

.logout-link {
    background: #dc2626;
}

/* HERO SECTION */

.hero {
    background: linear-gradient(120deg, #172554, #1e40af);
    padding: 55px 6%;
    color: white;
}

.hero-content {
    max-width: 1200px;
    margin: auto;
}

.hero-label {
    color: #fbbf24;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 2px;
    margin-bottom: 15px;
}

.hero h1 {
    font-size: 38px;
    margin-bottom: 13px;
}

.hero h1 span {
    color: #fbbf24;
}

.hero p {
    color: #dbeafe;
    font-size: 15px;
    line-height: 1.7;
    max-width: 550px;
}

/* MAIN CONTAINER */

.container {
    width: 88%;
    max-width: 1250px;
    margin: 40px auto;
}

/* PAGE HEADER */

.section-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 15px;
}

.section-header h2 {
    font-size: 27px;
    color: #172554;
}

.section-header p {
    color: #64748b;
    font-size: 13px;
    margin-top: 6px;
}

.add-btn {
    background: #2563eb;
    color: white;
    text-decoration: none;
    padding: 12px 18px;
    border-radius: 7px;
    font-size: 13px;
    font-weight: 700;
    transition: 0.3s;
}

.add-btn:hover {
    background: #1d4ed8;
}

/* SEARCH SECTION */

.search-section {
    background: white;
    padding: 20px;
    border-radius: 12px;
    margin-bottom: 30px;
    border: 1px solid #e2e8f0;
    box-shadow: 0 3px 12px rgba(15, 23, 42, 0.04);
}

.search-form {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.search-form input {
    flex: 1;
    min-width: 200px;
    padding: 13px 15px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    font-size: 14px;
    outline: none;
}

.search-form input:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.08);
}

.search-btn {
    padding: 12px 22px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
}

.search-btn:hover {
    background: #1d4ed8;
}

.view-all-btn {
    padding: 12px 20px;
    background: #eff6ff;
    color: #2563eb;
    border-radius: 7px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
}

.view-all-btn:hover {
    background: #dbeafe;
}

/* BOOK GRID */

.book-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 22px;
}

.book-card {
    background: white;
    border-radius: 12px;
    overflow: hidden;
    border: 1px solid #e2e8f0;
    transition: 0.3s;
    display: flex;
    flex-direction: column;
}

.book-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(15, 23, 42, 0.09);
    border-color: #bfdbfe;
}

/* BOOK COVER PLACEHOLDER */

.book-cover {
    height: 185px;
    background: linear-gradient(145deg, #dbeafe, #eff6ff);
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
}

.book-cover .book-symbol {
    font-size: 75px;
    filter: drop-shadow(0 7px 5px rgba(23, 37, 84, 0.15));
}

.book-cover .book-tag {
    position: absolute;
    top: 13px;
    left: 13px;
    background: #172554;
    color: white;
    padding: 5px 9px;
    font-size: 10px;
    font-weight: 700;
    border-radius: 4px;
}

/* BOOK INFORMATION */

.book-info {
    padding: 18px;
    display: flex;
    flex-direction: column;
    flex: 1;
}

.book-id {
    font-size: 11px;
    color: #94a3b8;
    margin-bottom: 8px;
}

.book-title {
    color: #172554;
    font-size: 16px;
    font-weight: 700;
    line-height: 1.5;
    margin-bottom: 10px;
    min-height: 48px;
    overflow-wrap: anywhere;
}

.isbn {
    color: #64748b;
    font-size: 11px;
    margin-bottom: 15px;
    overflow-wrap: anywhere;
}

.book-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 8px;
    margin-bottom: 15px;
}

.price {
    color: #1e40af;
    font-size: 20px;
    font-weight: 800;
}

.stock {
    font-size: 11px;
    padding: 5px 8px;
    border-radius: 20px;
    font-weight: 700;
}

.in-stock {
    background: #dcfce7;
    color: #15803d;
}

.low-stock {
    background: #fef3c7;
    color: #92400e;
}

.out-stock {
    background: #fee2e2;
    color: #b91c1c;
}

/* BUTTONS */

.btn {
    display: inline-block;
    text-align: center;
    text-decoration: none;
    border: none;
    border-radius: 6px;
    padding: 10px 12px;
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.details-btn {
    width: 100%;
    background: #eff6ff;
    color: #2563eb;
    margin-bottom: 10px;
}

.details-btn:hover {
    background: #dbeafe;
}

.customer-actions {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 8px;
}

.customer-actions form {
    min-width: 0;
}

.customer-actions button {
    width: 100%;
    min-height: 38px;
}

.cart-btn {
    background: #2563eb;
    color: white;
}

.cart-btn:hover {
    background: #1d4ed8;
}

.wishlist-btn {
    background: #fce7f3;
    color: #be185d;
}

.wishlist-btn:hover {
    background: #fbcfe8;
}

/* ADMIN ACTIONS */

.admin-actions {
    display: flex;
    gap: 8px;
    margin-top: 3px;
}

.admin-actions a,
.admin-actions form {
    flex: 1;
}

.admin-actions button {
    width: 100%;
}

.edit-btn {
    background: #fef3c7;
    color: #92400e;
}

.delete-btn {
    background: #fee2e2;
    color: #b91c1c;
}

.admin-actions .edit-btn:hover {
    background: #fde68a;
}

.admin-actions .delete-btn:hover {
    background: #fecaca;
}

/* EMPTY STATE */

.empty-state {
    background: white;
    text-align: center;
    padding: 65px 20px;
    border-radius: 12px;
    border: 1px solid #e2e8f0;
    grid-column: 1 / -1;
}

.empty-state .empty-icon {
    font-size: 55px;
    margin-bottom: 15px;
}

.empty-state h3 {
    color: #172554;
    font-size: 21px;
    margin-bottom: 10px;
}

.empty-state p {
    color: #64748b;
    font-size: 14px;
}

/* FOOTER */

.footer {
    margin-top: 60px;
    background: #172554;
    color: #cbd5e1;
    text-align: center;
    padding: 25px 15px;
    font-size: 12px;
}

.footer span {
    color: #fbbf24;
    font-weight: 700;
}

/* RESPONSIVE */

@media(max-width: 1050px) {
    .book-grid {
        grid-template-columns: repeat(3, minmax(0, 1fr));
    }
}

@media(max-width: 750px) {
    .navbar {
        padding: 16px 5%;
    }

    .hero {
        padding: 40px 6%;
    }

    .hero h1 {
        font-size: 30px;
    }

    .book-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 15px;
    }

    .container {
        width: 92%;
    }
}

@media(max-width: 480px) {
    .navbar {
        align-items: flex-start;
        flex-direction: column;
    }

    .nav-links {
        gap: 5px;
    }

    .nav-links a {
        padding: 7px 9px;
        font-size: 11px;
    }

    .hero h1 {
        font-size: 26px;
    }

    .section-header h2 {
        font-size: 23px;
    }

    .book-grid {
        grid-template-columns: 1fr;
    }

    .book-cover {
        height: 170px;
    }

    .search-form {
        flex-direction: column;
    }

    .search-form input {
        width: 100%;
    }

    .search-btn,
    .view-all-btn {
        width: 100%;
        text-align: center;
    }
}
</style>

</head>

<body>

<!-- NAVIGATION BAR -->

<nav class="navbar">

    <a href="${pageContext.request.contextPath}/home" class="logo">
        Book<span>Space</span>
    </a>

    <div class="nav-links">

        <c:choose>

            <c:when test="${not empty sessionScope.userId}">

                <span class="welcome">
                    Welcome, <c:out value="${sessionScope.userName}" />
                </span>

                <c:if test="${sessionScope.userRole eq 'ADMIN'}">

                    <a href="${pageContext.request.contextPath}/admin/dashboard">
                        Dashboard
                    </a>

                </c:if>

                <c:if test="${sessionScope.userRole eq 'USER'}">

                    <a href="${pageContext.request.contextPath}/cart/view">
                        🛒 My Cart
                    </a>

                    <a href="${pageContext.request.contextPath}/wishlist/view">
                        ♡ Wishlist
                    </a>

                    <a href="${pageContext.request.contextPath}/orders/my-orders">
                        My Orders
                    </a>

                </c:if>

                <a href="${pageContext.request.contextPath}/auth/logout"
                   class="logout-link">
                    Logout
                </a>

            </c:when>

            <c:otherwise>

                <a href="${pageContext.request.contextPath}/auth/login">
                    Login
                </a>

                <a href="${pageContext.request.contextPath}/users/add">
                    Register
                </a>

            </c:otherwise>

        </c:choose>

    </div>

</nav>


<!-- HERO SECTION -->

<section class="hero">

    <div class="hero-content">

        <div class="hero-label">
            WELCOME TO BOOKSPACE
        </div>

        <h1>
            Discover Your Next
            <span>Favourite Book.</span>
        </h1>

        <p>
            Explore our collection of books, discover new ideas,
            and find the perfect book for your next reading journey.
        </p>

    </div>

</section>


<!-- MAIN CONTENT -->

<main class="container">

    <!-- HEADER -->

    <div class="section-header">

        <div>

            <h2>Explore Our Collection</h2>

            <p>
                Find your next great read from our book collection.
            </p>

        </div>

        <c:if test="${sessionScope.userRole eq 'ADMIN'}">

            <a href="${pageContext.request.contextPath}/books/add"
               class="add-btn">
                + Add New Book
            </a>

        </c:if>

    </div>


    <!-- SEARCH -->

    <div class="search-section">

        <form action="${pageContext.request.contextPath}/books/search"
              method="get"
              class="search-form">

            <input
                type="text"
                name="keyword"
                placeholder="Search by title, ISBN or author..."
                value="<c:out value='${param.keyword}'/>">

            <button type="submit" class="search-btn">
                🔍 Search Books
            </button>

            <a href="${pageContext.request.contextPath}/books/list"
               class="view-all-btn">
                View All Books
            </a>

        </form>

    </div>


    <!-- BOOK CARDS -->

    <div class="book-grid">

        <c:choose>

            <c:when test="${not empty books}">

                <c:forEach var="book" items="${books}">

                    <div class="book-card">

                        <!-- BOOK COVER -->

                        <div class="book-cover">

                            <span class="book-tag">
                                BOOKSPACE
                            </span>

                            <div class="book-symbol">
                                📚
                            </div>

                        </div>


                        <!-- BOOK DETAILS -->

                        <div class="book-info">

                            <div class="book-id">
                                BOOK ID: <c:out value="${book.bookId}" />
                            </div>

                            <h3 class="book-title">
                                <c:out value="${book.title}" />
                            </h3>

                            <div class="isbn">
                                ISBN:
                                <c:out value="${book.isbn}" />
                            </div>


                            <div class="book-meta">

                                <div class="price">
                                    ₹<c:out value="${book.price}" />
                                </div>

                                <c:choose>

                                    <c:when test="${book.stock == 0}">

                                        <span class="stock out-stock">
                                            Out of Stock
                                        </span>

                                    </c:when>

                                    <c:when test="${book.stock <= 5}">

                                        <span class="stock low-stock">
                                            Only <c:out value="${book.stock}" /> left
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="stock in-stock">
                                            In Stock
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </div>


                            <!-- DETAILS BUTTON -->

                            <a class="btn details-btn"
                               href="${pageContext.request.contextPath}/books/details/${book.bookId}">
                                View Book Details →
                            </a>


                            <!-- CUSTOMER ACTIONS -->

                            <c:if test="${sessionScope.userRole eq 'USER'}">

                                <div class="customer-actions">

                                    <form
                                        action="${pageContext.request.contextPath}/cart/add"
                                        method="post">

                                        <input type="hidden"
                                               name="bookId"
                                               value="${book.bookId}">

                                        <input type="hidden"
                                               name="quantity"
                                               value="1">

                                        <button type="submit"
                                                class="btn cart-btn"
                                                <c:if test="${book.stock <= 0}">
                                                    disabled
                                                </c:if>>
                                            🛒 Add to Cart
                                        </button>

                                    </form>


                                    <form
                                        action="${pageContext.request.contextPath}/wishlist/add/${book.bookId}"
                                        method="post">

                                        <button type="submit"
                                                class="btn wishlist-btn">
                                            ♡ Wishlist
                                        </button>

                                    </form>

                                </div>

                            </c:if>


                            <!-- ADMIN ACTIONS -->

                            <c:if test="${sessionScope.userRole eq 'ADMIN'}">

                                <div class="admin-actions">

                                    <a class="btn edit-btn"
                                       href="${pageContext.request.contextPath}/books/edit/${book.bookId}">
                                        Edit
                                    </a>

                                    <form
                                        action="${pageContext.request.contextPath}/books/delete/${book.bookId}"
                                        method="post"
                                        onsubmit="return confirm('Are you sure you want to delete this book?');">

                                        <button type="submit"
                                                class="btn delete-btn">
                                            Delete
                                        </button>

                                    </form>

                                </div>

                            </c:if>

                        </div>

                    </div>

                </c:forEach>

            </c:when>


            <c:otherwise>

                <div class="empty-state">

                    <div class="empty-icon">
                        📚
                    </div>

                    <h3>No Books Found</h3>

                    <p>
                        We couldn't find any books matching your search.
                        Try another title or ISBN.
                    </p>

                </div>

            </c:otherwise>

        </c:choose>

    </div>

</main>


<!-- FOOTER -->

<footer class="footer">

    <p>
        © 2026 <span>BookSpace</span> – Online Bookstore Management Platform.
        All Rights Reserved.
    </p>

</footer>

</body>
</html>