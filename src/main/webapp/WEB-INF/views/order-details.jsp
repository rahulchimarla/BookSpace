<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details - Online Book Store</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    margin: 0;
}

.container {
    width: 85%;
    margin: 40px auto;
    background: white;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

h2, h3 {
    color: #333;
}

.order-info {
    line-height: 2;
    margin-bottom: 25px;
}

.status {
    font-weight: bold;
    color: #007bff;
}

.payment-box {
    margin: 30px 0;
    padding: 22px;
    background: #f8f9fa;
    border: 1px solid #ddd;
    border-radius: 8px;
}

.payment-box h3 {
    margin-top: 0;
}

.payment-info {
    line-height: 2;
}

.payment-status {
    font-weight: bold;
    color: #d39e00;
}

.paid {
    color: #28a745;
}

.cancelled-payment {
    color: #dc3545;
}

.tracking-box {
    margin: 35px 0;
    padding: 25px;
    background: #f8f9fa;
    border-radius: 8px;
}

.tracking-box h3 {
    text-align: center;
    margin-bottom: 35px;
}

.timeline {
    display: flex;
    justify-content: space-between;
    position: relative;
    margin: 30px 10px;
}

.timeline::before {
    content: "";
    position: absolute;
    top: 15px;
    left: 5%;
    width: 90%;
    height: 4px;
    background: #ddd;
    z-index: 0;
}

.step {
    position: relative;
    z-index: 1;
    text-align: center;
    width: 25%;
}

.circle {
    width: 32px;
    height: 32px;
    border-radius: 50%;
    background: #ddd;
    margin: 0 auto 12px;
    line-height: 32px;
    color: white;
    font-weight: bold;
}

.completed .circle {
    background: #28a745;
}

.step p {
    font-size: 14px;
    font-weight: bold;
    color: #777;
}

.completed p {
    color: #28a745;
}

.cancelled-box {
    text-align: center;
    padding: 20px;
    background: #f8d7da;
    color: #721c24;
    border-radius: 6px;
    font-weight: bold;
    margin: 25px 0;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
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

.btn {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 15px;
    background: #007bff;
    color: white;
    text-decoration: none;
    border-radius: 5px;
}

.success {
    color: green;
    margin-bottom: 15px;
}

.error {
    color: red;
    margin-bottom: 15px;
}
</style>

</head>

<body>

<div class="container">

    <h2>Order Details</h2>

    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <p class="success">
            <c:out value="${successMessage}" />
        </p>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <p class="error">
            <c:out value="${errorMessage}" />
        </p>
    </c:if>

    <!-- Order Information -->
    <div class="order-info">

        <p>
            <strong>Order ID:</strong>
            <c:out value="${order.orderId}" />
        </p>

        <p>
            <strong>Order Date:</strong>
            <c:out value="${order.orderDate}" />
        </p>

        <p>
            <strong>Total Amount:</strong>
            ₹<c:out value="${order.totalAmount}" />
        </p>

        <p>
            <strong>Order Status:</strong>
            <span class="status">
                <c:out value="${order.status}" />
            </span>
        </p>

    </div>

    <!-- Payment Information -->
    <div class="payment-box">

        <h3>Payment Information</h3>

        <c:choose>

            <c:when test="${not empty payment}">

                <div class="payment-info">

                    <p>
                        <strong>Payment ID:</strong>
                        <c:out value="${payment.paymentId}" />
                    </p>

                    <p>
                        <strong>Payment Method:</strong>
                        <c:out value="${payment.paymentMethod}" />
                    </p>

                    <p>
                        <strong>Payment Amount:</strong>
                        ₹<c:out value="${payment.amount}" />
                    </p>

                    <p>
                        <strong>Payment Status:</strong>

                        <c:choose>
                            <c:when test="${payment.paymentStatus eq 'PAID'}">
                                <span class="payment-status paid">PAID</span>
                            </c:when>

                            <c:when test="${payment.paymentStatus eq 'CANCELLED'}">
                                <span class="payment-status cancelled-payment">
                                    CANCELLED
                                </span>
                            </c:when>

                            <c:otherwise>
                                <span class="payment-status">
                                    <c:out value="${payment.paymentStatus}" />
                                </span>
                            </c:otherwise>
                        </c:choose>

                    </p>

                    <p>
                        <strong>Payment Date:</strong>

                        <c:choose>
                            <c:when test="${not empty payment.paymentDate}">
                                <c:out value="${payment.paymentDate}" />
                            </c:when>

                            <c:otherwise>
                                Not paid yet
                            </c:otherwise>
                        </c:choose>

                    </p>

                </div>

            </c:when>

            <c:otherwise>

                <p>No payment information available for this order.</p>

            </c:otherwise>

        </c:choose>

    </div>

    <!-- Order Tracking -->
    <div class="tracking-box">

        <h3>Track Your Order</h3>

        <c:choose>

            <%-- Cancelled Order --%>
            <c:when test="${order.status eq 'CANCELLED'}">

                <div class="cancelled-box">
                    Your order has been CANCELLED.
                </div>

            </c:when>

            <c:otherwise>

                <div class="timeline">

                    <!-- Step 1: Placed -->
                    <div class="step completed">

                        <div class="circle">&#10003;</div>

                        <p>Order Placed</p>

                    </div>

                    <!-- Step 2: Confirmed -->
                    <div class="step ${order.status eq 'CONFIRMED' or order.status eq 'SHIPPED' or order.status eq 'DELIVERED' ? 'completed' : ''}">

                        <div class="circle">
                            <c:if test="${order.status eq 'CONFIRMED' or order.status eq 'SHIPPED' or order.status eq 'DELIVERED'}">
                                &#10003;
                            </c:if>
                        </div>

                        <p>Confirmed</p>

                    </div>

                    <!-- Step 3: Shipped -->
                    <div class="step ${order.status eq 'SHIPPED' or order.status eq 'DELIVERED' ? 'completed' : ''}">

                        <div class="circle">
                            <c:if test="${order.status eq 'SHIPPED' or order.status eq 'DELIVERED'}">
                                &#10003;
                            </c:if>
                        </div>

                        <p>Shipped</p>

                    </div>

                    <!-- Step 4: Delivered -->
                    <div class="step ${order.status eq 'DELIVERED' ? 'completed' : ''}">

                        <div class="circle">
                            <c:if test="${order.status eq 'DELIVERED'}">
                                &#10003;
                            </c:if>
                        </div>

                        <p>Delivered</p>

                    </div>

                </div>

            </c:otherwise>

        </c:choose>

    </div>

    <!-- Purchased Books -->
    <h3>Purchased Books</h3>

    <table>

        <thead>
            <tr>
                <th>Item ID</th>
                <th>Book ID</th>
                <th>Quantity</th>
                <th>Price</th>
                <th>Subtotal</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="item" items="${orderItems}">

                <tr>

                    <td>
                        <c:out value="${item.itemId}" />
                    </td>

                    <td>
                        <c:out value="${item.bookId}" />
                    </td>

                    <td>
                        <c:out value="${item.quantity}" />
                    </td>

                    <td>
                        ₹<c:out value="${item.price}" />
                    </td>

                    <td>
                        ₹<c:out value="${item.price * item.quantity}" />
                    </td>

                </tr>

            </c:forEach>

        </tbody>

    </table>

    <!-- Navigation -->
    <a class="btn"
       href="${pageContext.request.contextPath}/orders/my-orders">
        My Orders
    </a>

    <a class="btn"
       href="${pageContext.request.contextPath}/books/list">
        Continue Shopping
    </a>

</div>

</body>
</html>