<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add New Book | BookSpace Admin</title>

<style>
:root {
    --navy: #172554;
    --blue: #2563eb;
    --background: #f8fafc;
    --white: #ffffff;
    --text: #1e293b;
    --muted: #64748b;
    --border: #e2e8f0;
    --gold: #fbbf24;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: var(--background);
    color: var(--text);
}

.layout {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 250px;
    background: var(--navy);
    color: white;
    padding: 28px 18px;
    flex-shrink: 0;
}

.brand {
    font-size: 25px;
    font-weight: bold;
    margin-bottom: 38px;
    padding-left: 12px;
}

.brand span {
    color: var(--gold);
}

.sidebar-title {
    color: #94a3b8;
    font-size: 11px;
    text-transform: uppercase;
    letter-spacing: 1.5px;
    padding: 0 12px;
    margin-bottom: 12px;
}

.nav-link {
    display: block;
    padding: 13px 14px;
    margin-bottom: 7px;
    color: #cbd5e1;
    text-decoration: none;
    border-radius: 8px;
    font-size: 14px;
    transition: 0.2s;
}

.nav-link:hover,
.nav-link.active {
    background: #263b70;
    color: white;
}

.nav-link.active {
    border-left: 4px solid var(--gold);
}

/* Main Content */
.main {
    flex: 1;
    min-width: 0;
}

.topbar {
    height: 75px;
    background: white;
    border-bottom: 1px solid var(--border);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 35px;
}

.topbar h2 {
    font-size: 20px;
}

.admin-label {
    color: var(--muted);
    font-size: 14px;
}

.content {
    padding: 35px;
    max-width: 1100px;
    margin: auto;
}

.breadcrumb {
    color: var(--muted);
    font-size: 13px;
    margin-bottom: 22px;
}

.breadcrumb span {
    color: var(--blue);
}

.page-heading {
    margin-bottom: 25px;
}

.page-heading h1 {
    font-size: 27px;
    margin-bottom: 8px;
}

.page-heading p {
    color: var(--muted);
    font-size: 14px;
}

/* Form Card */
.form-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 14px;
    padding: 32px;
    box-shadow: 0 4px 15px rgba(15, 23, 42, 0.04);
}

.form-header {
    padding-bottom: 22px;
    border-bottom: 1px solid var(--border);
    margin-bottom: 25px;
}

.form-header h3 {
    font-size: 18px;
    margin-bottom: 7px;
}

.form-header p {
    color: var(--muted);
    font-size: 13px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 22px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.full-width {
    grid-column: 1 / -1;
}

label {
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 9px;
}

.required {
    color: #dc2626;
}

input,
textarea {
    width: 100%;
    padding: 13px 14px;
    border: 1px solid var(--border);
    border-radius: 8px;
    font-size: 14px;
    font-family: inherit;
    outline: none;
    background: white;
    transition: 0.2s;
}

input:focus,
textarea:focus {
    border-color: var(--blue);
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

textarea {
    resize: vertical;
    min-height: 120px;
}

.helper {
    color: var(--muted);
    font-size: 12px;
    margin-top: 7px;
}

/* Messages */
.success {
    background: #dcfce7;
    color: #166534;
    border: 1px solid #bbf7d0;
    padding: 13px 16px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 14px;
}

.error {
    background: #fee2e2;
    color: #991b1b;
    border: 1px solid #fecaca;
    padding: 13px 16px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 14px;
}

/* Buttons */
.form-actions {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    margin-top: 30px;
    padding-top: 22px;
    border-top: 1px solid var(--border);
}

.btn {
    display: inline-block;
    padding: 12px 22px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    text-decoration: none;
    cursor: pointer;
    border: none;
    text-align: center;
}

.btn-primary {
    background: var(--blue);
    color: white;
}

.btn-primary:hover {
    background: #1d4ed8;
}

.btn-secondary {
    background: #f1f5f9;
    color: var(--text);
}

.btn-secondary:hover {
    background: #e2e8f0;
}

/* Responsive */
@media (max-width: 850px) {
    .sidebar {
        width: 200px;
    }

    .content {
        padding: 25px 18px;
    }

    .topbar {
        padding: 0 20px;
    }
}

@media (max-width: 600px) {
    .layout {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
        padding: 15px;
    }

    .brand {
        margin-bottom: 15px;
    }

    .sidebar-title {
        display: none;
    }

    .nav-link {
        display: inline-block;
        margin: 3px;
        padding: 10px;
    }

    .topbar {
        height: 60px;
    }

    .content {
        padding: 20px 14px;
    }

    .form-card {
        padding: 20px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .full-width {
        grid-column: auto;
    }

    .form-actions {
        flex-direction: column;
    }

    .btn {
        width: 100%;
    }
}
</style>
</head>

<body>

<div class="layout">

    <!-- Sidebar -->
    <aside class="sidebar">

        <div class="brand">Book<span>Space</span></div>

        <div class="sidebar-title">Main Menu</div>

        <a href="${pageContext.request.contextPath}/admin/dashboard"
           class="nav-link">Dashboard</a>

        <a href="${pageContext.request.contextPath}/books/list"
           class="nav-link">Manage Books</a>

        <a href="${pageContext.request.contextPath}/books/add"
           class="nav-link active">Add New Book</a>

        <a href="${pageContext.request.contextPath}/authors/list"
           class="nav-link">Authors</a>

        <a href="${pageContext.request.contextPath}/categories/list"
           class="nav-link">Categories</a>

        <a href="${pageContext.request.contextPath}/users/list"
           class="nav-link">Users</a>

        <div class="sidebar-title" style="margin-top: 30px;">Management</div>

        <a href="${pageContext.request.contextPath}/admin/orders"
           class="nav-link">Orders</a>

        <a href="${pageContext.request.contextPath}/admin/inventory"
           class="nav-link">Inventory</a>

        <a href="${pageContext.request.contextPath}/admin/payments"
           class="nav-link">Payments</a>

        <a href="${pageContext.request.contextPath}/auth/logout"
           class="nav-link">Logout</a>

    </aside>

    <!-- Main Content -->
    <main class="main">

        <header class="topbar">
            <h2>Add New Book</h2>
            <div class="admin-label">Admin Panel</div>
        </header>

        <section class="content">

            <div class="breadcrumb">
                Dashboard / Manage Books / <span>Add New Book</span>
            </div>

            <div class="page-heading">
                <h1>Add a New Book</h1>
                <p>Enter the book information to add it to your bookstore.</p>
            </div>

            <div class="form-card">

                <div class="form-header">
                    <h3>Book Information</h3>
                    <p>Fields marked with * are mandatory.</p>
                </div>

                <%-- Success Message --%>
                <%
                    String success = (String) request.getAttribute("successMessage");
                    if (success != null) {
                %>
                    <p class="success"><%= success %></p>
                <%
                    }
                %>

                <%-- Error Message --%>
                <%
                    String error = (String) request.getAttribute("errorMessage");
                    if (error != null) {
                %>
                    <p class="error"><%= error %></p>
                <%
                    }
                %>

                <form action="${pageContext.request.contextPath}/books/add"
                      method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>Book Title <span class="required">*</span></label>
                            <input type="text" name="title"
                                   placeholder="Enter book title" required>
                        </div>

                        <div class="form-group">
                            <label>ISBN <span class="required">*</span></label>
                            <input type="text" name="isbn"
                                   placeholder="Enter ISBN number" required>
                        </div>

                        <div class="form-group">
                            <label>Price (₹) <span class="required">*</span></label>
                            <input type="number" name="price"
                                   placeholder="Enter book price"
                                   step="0.01" min="0.01" required>
                        </div>

                        <div class="form-group">
                            <label>Available Stock <span class="required">*</span></label>
                            <input type="number" name="stock"
                                   placeholder="Enter stock quantity"
                                   min="0" required>
                        </div>

                        <div class="form-group">
                            <label>Author ID <span class="required">*</span></label>
                            <input type="number" name="authorId"
                                   placeholder="Enter author ID"
                                   min="1" required>
                        </div>

                        <div class="form-group">
                            <label>Category ID <span class="required">*</span></label>
                            <input type="number" name="categoryId"
                                   placeholder="Enter category ID"
                                   min="1" required>
                        </div>

                        <div class="form-group full-width">
                            <label>Book Description</label>
                            <textarea name="description"
                                      placeholder="Write a short description about this book..."></textarea>
                            <span class="helper">
                                Provide a brief introduction to the book.
                            </span>
                        </div>

                    </div>

                    <div class="form-actions">

                        <a href="${pageContext.request.contextPath}/books/list"
                           class="btn btn-secondary">Cancel</a>

                        <button type="submit" class="btn btn-primary">
                            + Add Book
                        </button>

                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>