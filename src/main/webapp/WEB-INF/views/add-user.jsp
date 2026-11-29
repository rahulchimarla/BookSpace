<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Registration | BookSpace</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f1f5f9;
    min-height: 100vh;
    padding: 35px 15px;
    color: #172554;
}

/* Main Layout */

.register-wrapper {
    max-width: 1000px;
    min-height: 650px;
    margin: auto;
    background: white;
    display: grid;
    grid-template-columns: 0.85fr 1.15fr;
    border-radius: 18px;
    overflow: hidden;
    box-shadow: 0 15px 45px rgba(15, 23, 42, 0.10);
}

/* Left Branding */

.brand-section {
    background: linear-gradient(145deg, #172554, #1e40af);
    color: white;
    padding: 45px 35px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.logo {
    font-size: 27px;
    font-weight: 800;
}

.logo span {
    color: #fbbf24;
}

.brand-content {
    margin-top: 40px;
}

.brand-content .tagline {
    color: #fbbf24;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 2px;
    margin-bottom: 18px;
}

.brand-content h1 {
    font-size: 35px;
    line-height: 1.3;
    margin-bottom: 18px;
}

.brand-content h1 span {
    color: #fbbf24;
}

.brand-content p {
    color: #dbeafe;
    font-size: 14px;
    line-height: 1.9;
}

.book-icon {
    font-size: 100px;
    text-align: center;
    margin-top: 35px;
}

.brand-footer {
    color: #bfdbfe;
    font-size: 12px;
}

/* Right Form */

.form-section {
    padding: 45px 50px;
}

.form-heading {
    margin-bottom: 25px;
}

.form-heading .subtitle {
    color: #2563eb;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 1.5px;
    margin-bottom: 9px;
}

.form-heading h2 {
    color: #172554;
    font-size: 29px;
    margin-bottom: 9px;
}

.form-heading p {
    color: #64748b;
    font-size: 13px;
    line-height: 1.6;
}

/* Messages */

.message {
    padding: 12px 14px;
    border-radius: 7px;
    font-size: 13px;
    margin-bottom: 18px;
    line-height: 1.5;
}

.success {
    background: #f0fdf4;
    color: #15803d;
    border: 1px solid #bbf7d0;
}

.error {
    background: #fef2f2;
    color: #b91c1c;
    border: 1px solid #fecaca;
}

/* Form Fields */

.form-group {
    margin-bottom: 17px;
}

label {
    display: block;
    font-size: 13px;
    font-weight: 700;
    color: #334155;
    margin-bottom: 8px;
}

.input-wrapper {
    position: relative;
}

.input-icon {
    position: absolute;
    left: 13px;
    top: 50%;
    transform: translateY(-50%);
    color: #94a3b8;
    font-size: 15px;
}

input {
    width: 100%;
    padding: 13px 14px 13px 40px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    font-size: 13px;
    outline: none;
    transition: 0.3s;
    color: #172554;
}

input:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.10);
}

.password-input {
    padding-right: 65px;
}

.toggle-password {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: transparent;
    color: #2563eb;
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
}

.note {
    color: #94a3b8;
    font-size: 11px;
    margin-top: 6px;
}

/* Submit Button */

.register-btn {
    width: 100%;
    padding: 14px;
    margin-top: 8px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.register-btn:hover {
    background: #1d4ed8;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(37, 99, 235, 0.18);
}

/* Links */

.login-link {
    text-align: center;
    margin-top: 23px;
    color: #64748b;
    font-size: 13px;
}

.login-link a,
.back-link a {
    color: #2563eb;
    text-decoration: none;
    font-weight: 700;
}

.login-link a:hover,
.back-link a:hover {
    text-decoration: underline;
}

.back-link {
    text-align: center;
    margin-top: 18px;
    font-size: 13px;
}

.back-link a {
    color: #64748b;
}

/* Responsive */

@media(max-width: 800px) {
    .register-wrapper {
        max-width: 520px;
        grid-template-columns: 1fr;
    }

    .brand-section {
        min-height: 260px;
        padding: 30px;
    }

    .brand-content {
        margin-top: 30px;
    }

    .brand-content h1 {
        font-size: 28px;
    }

    .book-icon {
        display: none;
    }

    .brand-footer {
        margin-top: 25px;
    }

    .form-section {
        padding: 35px 30px;
    }
}

@media(max-width: 480px) {
    body {
        padding: 12px;
    }

    .form-section {
        padding: 30px 22px;
    }

    .brand-section {
        padding: 25px;
    }
}
</style>

</head>

<body>

<div class="register-wrapper">

    <!-- LEFT BRANDING SECTION -->

    <section class="brand-section">

        <div class="logo">
            📚 Book<span>Space</span>
        </div>

        <div class="brand-content">

            <div class="tagline">
                DISCOVER YOUR NEXT STORY
            </div>

            <h1>
                Join the World of
                <span>Books.</span>
            </h1>

            <p>
                Create your BookSpace account and explore
                a world of knowledge, imagination and
                endless reading possibilities.
            </p>

            <div class="book-icon">
                📖
            </div>

        </div>

        <div class="brand-footer">
            Your Space. Your Stories. Your Books.
        </div>

    </section>


    <!-- REGISTRATION FORM -->

    <section class="form-section">

        <div class="form-heading">

            <c:choose>
                <c:when test="${sessionScope.userRole == 'ADMIN'}">
                    <div class="subtitle">ADMINISTRATION</div>
                    <h2>Add New User</h2>
                    <p>Create a new customer account.</p>
                </c:when>

                <c:otherwise>
                    <div class="subtitle">CUSTOMER REGISTRATION</div>
                    <h2>Create Account</h2>
                    <p>Fill in your details to join BookSpace.</p>
                </c:otherwise>
            </c:choose>

        </div>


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


        <!-- REGISTRATION FORM -->

        <form action="${pageContext.request.contextPath}/users/add"
              method="post">

            <div class="form-group">

                <label for="name">Full Name</label>

                <div class="input-wrapper">

                    <span class="input-icon">👤</span>

                    <input
                        type="text"
                        id="name"
                        name="name"
                        maxlength="100"
                        placeholder="Enter your full name"
                        autocomplete="name"
                        required>

                </div>

            </div>


            <div class="form-group">

                <label for="email">Email Address</label>

                <div class="input-wrapper">

                    <span class="input-icon">✉</span>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        maxlength="150"
                        placeholder="Enter your email address"
                        autocomplete="email"
                        required>

                </div>

            </div>


            <div class="form-group">

                <label for="passwordHash">Password</label>

                <div class="input-wrapper">

                    <span class="input-icon">🔒</span>

                    <input
                        type="password"
                        id="passwordHash"
                        name="passwordHash"
                        class="password-input"
                        minlength="8"
                        maxlength="100"
                        placeholder="Create a password"
                        autocomplete="new-password"
                        required>

                    <button
                        type="button"
                        class="toggle-password"
                        onclick="togglePassword()">
                        Show
                    </button>

                </div>

                <p class="note">
                    Password must contain at least 8 characters.
                </p>

            </div>


            <div class="form-group">

                <label for="phone">Phone Number</label>

                <div class="input-wrapper">

                    <span class="input-icon">📱</span>

                    <input
                        type="tel"
                        id="phone"
                        name="phone"
                        maxlength="15"
                        pattern="[0-9]{10,15}"
                        placeholder="Enter your phone number"
                        autocomplete="tel"
                        title="Enter 10 to 15 digits">

                </div>

                <p class="note">
                    Enter 10 to 15 digits.
                </p>

            </div>


            <button type="submit" class="register-btn">
                Create BookSpace Account →
            </button>

        </form>


        <!-- ADMIN / CUSTOMER NAVIGATION -->

        <c:choose>

            <c:when test="${sessionScope.userRole == 'ADMIN'}">

                <div class="back-link">
                    <a href="${pageContext.request.contextPath}/users/list">
                        ← Back to User List
                    </a>
                </div>

            </c:when>

            <c:otherwise>

                <div class="login-link">
                    Already have an account?
                    <a href="${pageContext.request.contextPath}/auth/customer-login">
                        Sign In
                    </a>
                </div>

                <div class="back-link">
                    <a href="${pageContext.request.contextPath}/home">
                        ← Back to Home
                    </a>
                </div>

            </c:otherwise>

        </c:choose>

    </section>

</div>


<script>
function togglePassword() {

    const password = document.getElementById("passwordHash");
    const button = document.querySelector(".toggle-password");

    if (password.type === "password") {
        password.type = "text";
        button.textContent = "Hide";
    } else {
        password.type = "password";
        button.textContent = "Show";
    }
}
</script>

</body>
</html>