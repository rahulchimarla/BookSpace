
package com.bookstore.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.OrderDAO;
import com.bookstore.model.Order;
import com.bookstore.model.OrderItem;

@Service
public class OrderService {

    private final OrderDAO orderDAO;
    private final JdbcTemplate jdbcTemplate;
    private final PaymentService paymentService;

    @Autowired
    public OrderService(
            OrderDAO orderDAO,
            JdbcTemplate jdbcTemplate,
            PaymentService paymentService) {

        this.orderDAO = orderDAO;
        this.jdbcTemplate = jdbcTemplate;
        this.paymentService = paymentService;
    }

    // Place order from customer cart
    @Transactional
    public int placeOrder(int userId) {

        if (userId <= 0) {
            throw new IllegalArgumentException("Invalid user ID.");
        }

        List<Map<String, Object>> cartItems = jdbcTemplate.queryForList(
                "SELECT ci.book_id, ci.quantity, b.price, b.stock " +
                "FROM carts c " +
                "JOIN cart_items ci ON c.cart_id = ci.cart_id " +
                "JOIN books b ON ci.book_id = b.book_id " +
                "WHERE c.user_id = ?",
                userId);

        if (cartItems.isEmpty()) {
            throw new IllegalStateException("Your cart is empty.");
        }

        BigDecimal totalAmount = BigDecimal.ZERO;

        // Calculate total amount
        for (Map<String, Object> item : cartItems) {

            int quantity = ((Number) item.get("quantity")).intValue();
            BigDecimal price = (BigDecimal) item.get("price");

            if (quantity <= 0 || price == null || price.signum() < 0) {
                throw new IllegalStateException("Invalid cart item.");
            }

            totalAmount = totalAmount.add(
                    price.multiply(BigDecimal.valueOf(quantity)));
        }

        // Create order
        Order order = new Order();
        order.setUserId(userId);
        order.setTotalAmount(totalAmount);
        order.setStatus("PLACED");

        int orderId = orderDAO.saveOrder(order);

        // Save order items and reduce stock
        for (Map<String, Object> item : cartItems) {

            int bookId = ((Number) item.get("book_id")).intValue();
            int quantity = ((Number) item.get("quantity")).intValue();
            BigDecimal price = (BigDecimal) item.get("price");

            String stockSql =
                    "UPDATE books SET stock = stock - ? " +
                    "WHERE book_id = ? AND stock >= ?";

            int updatedRows = jdbcTemplate.update(
                    stockSql, quantity, bookId, quantity);

            if (updatedRows != 1) {
                throw new IllegalStateException(
                        "Insufficient stock for book ID: " + bookId);
            }

            OrderItem orderItem = new OrderItem();

            orderItem.setOrderId(orderId);
            orderItem.setBookId(bookId);
            orderItem.setQuantity(quantity);
            orderItem.setPrice(price);

            orderDAO.saveOrderItem(orderItem);
        }

        // Create COD payment record
        paymentService.createCODPayment(orderId, totalAmount);

        // Clear customer's cart
        jdbcTemplate.update(
                "DELETE FROM cart_items " +
                "WHERE cart_id = (SELECT cart_id FROM carts WHERE user_id = ?)",
                userId);

        return orderId;
    }

    // Get order by ID
    public Order getOrderById(int orderId) {
        return orderDAO.getOrderById(orderId);
    }

    // Get all orders for admin
    public List<Order> getAllOrders() {
        return orderDAO.getAllOrders();
    }

    // Get orders for a particular customer
    public List<Order> getOrdersByUserId(int userId) {
        return orderDAO.getOrdersByUserId(userId);
    }

    // Get items belonging to an order
    public List<OrderItem> getOrderItems(int orderId) {
        return orderDAO.getOrderItems(orderId);
    }

    // Cancel customer's own order
    @Transactional
    public void cancelOrder(int orderId, int userId) {

        if (orderId <= 0 || userId <= 0) {
            throw new IllegalArgumentException(
                    "Invalid order or user ID.");
        }

        List<Map<String, Object>> orders = jdbcTemplate.queryForList(
                "SELECT user_id, status FROM orders " +
                "WHERE order_id = ? FOR UPDATE",
                orderId);

        if (orders.isEmpty()) {
            throw new IllegalStateException("Order not found.");
        }

        Map<String, Object> order = orders.get(0);

        int orderUserId =
                ((Number) order.get("user_id")).intValue();

        String currentStatus = (String) order.get("status");

        if (orderUserId != userId) {
            throw new IllegalArgumentException(
                    "You cannot cancel another customer's order.");
        }

        if (!"PLACED".equals(currentStatus)
                && !"CONFIRMED".equals(currentStatus)) {

            throw new IllegalStateException(
                    "This order cannot be cancelled.");
        }

        List<Map<String, Object>> items = jdbcTemplate.queryForList(
                "SELECT book_id, quantity FROM order_items " +
                "WHERE order_id = ?",
                orderId);

        if (items.isEmpty()) {
            throw new IllegalStateException(
                    "No items found for this order.");
        }

        // Restore book stock
        for (Map<String, Object> item : items) {

            int bookId =
                    ((Number) item.get("book_id")).intValue();

            int quantity =
                    ((Number) item.get("quantity")).intValue();

            if (quantity <= 0) {
                throw new IllegalStateException(
                        "Invalid order item quantity.");
            }

            int updatedRows = jdbcTemplate.update(
                    "UPDATE books SET stock = stock + ? WHERE book_id = ?",
                    quantity, bookId);

            if (updatedRows != 1) {
                throw new IllegalStateException(
                        "Unable to restore stock for book ID: " + bookId);
            }
        }

        // Update order status
        int updatedRows = jdbcTemplate.update(
                "UPDATE orders SET status = 'CANCELLED' " +
                "WHERE order_id = ? AND user_id = ? " +
                "AND status IN ('PLACED', 'CONFIRMED')",
                orderId, userId);

        if (updatedRows != 1) {
            throw new IllegalStateException(
                    "Order cancellation failed.");
        }
    }

    // Update order status (Admin)
    @Transactional
    public void updateOrderStatus(int orderId, String status) {

        if (orderId <= 0) {
            throw new IllegalArgumentException("Invalid order ID.");
        }

        if (status == null ||
                !List.of("PLACED", "CONFIRMED", "SHIPPED",
                        "DELIVERED", "CANCELLED").contains(status)) {

            throw new IllegalArgumentException("Invalid order status.");
        }

        int updatedRows = orderDAO.updateOrderStatus(orderId, status);

        if (updatedRows != 1) {
            throw new IllegalStateException("Order not found.");
        }
    }
}
