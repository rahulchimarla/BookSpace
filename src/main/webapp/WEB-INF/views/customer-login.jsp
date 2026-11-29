<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Login | BookSpace</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f8fafc;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 30px;
    color: #172554;
}

/* Main Layout */

.login-wrapper {
    width: 100%;
    max-width: 1050px;
    min-height: 620px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 50px rgba(15, 23, 42, 0.10);
}

/* Left Branding Section */

.brand-section {
    background: linear-gradient(145deg, #172554, #1e40af);
    color: white;
    padding: 55px 45px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.brand-logo {
    font-size: 27px;
    font-weight: 800;
    letter-spacing: 0.5px;
}

.brand-logo span {
    color: #fbbf24;
}

.brand-content {
    margin-top: 40px;
}

.brand-content .tagline {
    color: #fbbf24;
    font-size: 13px;
    font-weight: 700;
    letter-spacing: 2px;
    margin-bottom: 20px;
}

.brand-content h1 {
    font-size: 39px;
    line-height: 1.25;
    margin-bottom: 20px;
}

.brand-content h1 span {
    color: #fbbf24;
}

.brand-content p {
    color: #dbeafe;
    font-size: 15px;
    line-height: 1.9;
    max-width: 380px;
}

.book-illustration {
    text-align: center;
    font-size: 105px;
    margin-top: 35px;
}

.brand-footer {
    color: #bfdbfe;
    font-size: 12px;
}

/* Right Login Section */

.form-section {
    padding: 55px 55px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.form-heading {
    margin-bottom: 32px;
}

.form-heading .welcome {
    color: #2563eb;
    font-size: 13px;
    font-weight: 700;
    letter-spacing: 1px;
    margin-bottom: 10px;
}

.form-heading h2 {
    font-size: 30px;
    color: #172554;
    margin-bottom: 10px;
}

.form-heading p {
    color: #64748b;
    font-size: 14px;
}

/* Messages */

.message {
    padding: 12px 15px;
    border-radius: 7px;
    font-size: 13px;
    margin-bottom: 20px;
    line-height: 1.5;
}

.error {
    background: #fef2f2;
    color: #b91c1c;
    border: 1px solid #fecaca;
}

.success {
    background: #f0fdf4;
    color: #15803d;
    border: 1px solid #bbf7d0;
}

/* Form */

.form-group {
    margin-bottom: 21px;
}

label {
    display: block;
    font-size: 13px;
    font-weight: 700;
    color: #334155;
    margin-bottom: 9px;
}

.input-wrapper {
    position: relative;
}

.input-wrapper .field-icon {
    position: absolute;
    left: 14px;
    top: 50%;
    transform: translateY(-50%);
    font-size: 16px;
    color: #94a3b8;
}

input {
    width: 100%;
    padding: 14px 15px 14px 43px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 14px;
    outline: none;
    transition: 0.3s;
    background: #fff;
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
    right: 13px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: transparent;
    color: #2563eb;
    font-size: 12px;
    font-weight: 700;
    cursor: pointer;
}

/* Login Button */

.login-btn {
    width: 100%;
    padding: 15px;
    background: #2563eb;
    border: none;
    border-radius: 8px;
    color: white;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
    margin-top: 5px;
}

.login-btn:hover {
    background: #1d4ed8;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(37, 99, 235, 0.2);
}

/* Registration */

.register {
    text-align: center;
    margin-top: 27px;
    color: #64748b;
    font-size: 14px;
}

.register a {
    color: #2563eb;
    font-weight: 700;
    text-decoration: none;
}

.register a:hover {
    text-decoration: underline;
}

/* Back Link */

.back-home {
    text-align: center;
    margin-top: 25px;
}

.back-home a {
    color: #64748b;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
}

.back-home a:hover {
    color: #2563eb;
}

/* Responsive */

@media(max-width: 850px) {
    .login-wrapper {
        max-width: 520px;
        grid-template-columns: 1fr;
    }

    .brand-section {
        padding: 30px;
        min-height: 270px;
    }

    .brand-content {
        margin-top: 30px;
    }

    .brand-content h1 {
        font-size: 30px;
    }

    .book-illustration {
        display: none;
    }

    .brand-footer {
        margin-top: 30px;
    }

    .form-section {
        padding: 40px 35px;
    }
}

@media(max-width: 480px) {
    body {
        padding: 12px;
    }

    .form-section {
        padding: 35px 22px;
    }

    .brand-section {
        padding: 25px;
    }

    .form-heading h2 {
        font-size: 26px;
    }
}
</style>

</head>

<body>

<div class="login-wrapper">

    <!-- LEFT BRANDING SECTION -->

    <section class="brand-section">

        <div class="brand-logo">
            📚 Book<span>Space</span>
        </div>

        <div class="brand-content">

            <div class="tagline">
                YOUR NEXT CHAPTER STARTS HERE
            </div>

            <h1>
                Welcome Back to
                <span>BookSpace.</span>
            </h1>

            <p>
                Every book opens a new world.
                Sign in to explore your favourite books,
                discover new stories, and continue your
                reading journey.
            </p>

            <div class="book-illustration">
                📚
            </div>

        </div>

        <div class="brand-footer">
            Your Space. Your Stories. Your Books.
        </div>

    </section>


    <!-- RIGHT LOGIN FORM -->

    <section class="form-section">

        <div class="form-heading">

            <div class="welcome">
                CUSTOMER ACCOUNT
            </div>

            <h2>Sign In</h2>

            <p>
                Enter your credentials to access your account.
            </p>

        </div>


        <!-- ERROR MESSAGE -->

        <c:if test="${not empty errorMessage}">
            <div class="message error">
                <c:out value="${errorMessage}" />
            </div>
        </c:if>


        <!-- SUCCESS MESSAGE -->

        <c:if test="${not empty successMessage}">
            <div class="message success">
                <c:out value="${successMessage}" />
            </div>
        </c:if>


        <!-- LOGIN FORM -->

        <form action="${pageContext.request.contextPath}/auth/login"
              method="post">

            <input type="hidden" name="expectedRole" value="USER">

            <div class="form-group">

                <label for="email">Email Address</label>

                <div class="input-wrapper">

                    <span class="field-icon">✉</span>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        placeholder="Enter your email address"
                        autocomplete="email"
                        required>

                </div>

            </div>


            <div class="form-group">

                <label for="password">Password</label>

                <div class="input-wrapper">

                    <span class="field-icon">🔒</span>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        class="password-input"
                        placeholder="Enter your password"
                        autocomplete="current-password"
                        required>

                    <button
                        type="button"
                        class="toggle-password"
                        onclick="togglePassword()">
                        Show
                    </button>

                </div>

            </div>


            <button type="submit" class="login-btn">
                Sign In to BookSpace →
            </button>

        </form>


        <!-- REGISTER -->

        <div class="register">

            <p>
                Don't have an account?
                <a href="${pageContext.request.contextPath}/users/add">
                    Create Account
                </a>
            </p>

        </div>


        <!-- BACK TO HOME -->

        <div class="back-home">

            <a href="${pageContext.request.contextPath}/home">
                ← Back to Home
            </a>

        </div>

    </section>

</div>


<script>
function togglePassword() {

    const password = document.getElementById("password");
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