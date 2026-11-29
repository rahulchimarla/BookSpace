
package com.bookstore.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Payment;

@Repository
public class PaymentDAO {

    private final JdbcTemplate jdbcTemplate;

    @Autowired
    public PaymentDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Save payment
    public int savePayment(Payment payment) {

        String sql = "INSERT INTO payments "
                + "(order_id, payment_method, payment_status, amount, transaction_reference) "
                + "VALUES (?, ?, ?, ?, ?)";

        return jdbcTemplate.update(
                sql,
                payment.getOrderId(),
                payment.getPaymentMethod(),
                payment.getPaymentStatus(),
                payment.getAmount(),
                payment.getTransactionReference()
        );
    }

    // Get payment by order ID
    public Payment getPaymentByOrderId(int orderId) {

        String sql = "SELECT * FROM payments WHERE order_id = ?";

        return jdbcTemplate.queryForObject(
                sql,
                paymentRowMapper(),
                orderId
        );
    }

    // Get payment by payment ID
    public Payment getPaymentById(int paymentId) {

        String sql = "SELECT * FROM payments WHERE payment_id = ?";

        return jdbcTemplate.queryForObject(
                sql,
                paymentRowMapper(),
                paymentId
        );
    }

    // Get all payments
    public List<Payment> getAllPayments() {

        String sql = "SELECT * FROM payments ORDER BY created_at DESC";

        return jdbcTemplate.query(sql, paymentRowMapper());
    }

    // Update payment status
    public int updatePaymentStatus(int paymentId, String status) {

        String sql;

        if ("PAID".equals(status)) {
            sql = "UPDATE payments SET payment_status = ?, "
                    + "payment_date = CURRENT_TIMESTAMP WHERE payment_id = ?";
        } else {
            sql = "UPDATE payments SET payment_status = ? "
                    + "WHERE payment_id = ?";
        }

        return jdbcTemplate.update(sql, status, paymentId);
    }

    // RowMapper
    private RowMapper<Payment> paymentRowMapper() {

        return (rs, rowNum) -> {

            Payment payment = new Payment();

            payment.setPaymentId(rs.getInt("payment_id"));
            payment.setOrderId(rs.getInt("order_id"));
            payment.setPaymentMethod(rs.getString("payment_method"));
            payment.setPaymentStatus(rs.getString("payment_status"));
            payment.setAmount(rs.getBigDecimal("amount"));
            payment.setTransactionReference(
                    rs.getString("transaction_reference"));
            payment.setPaymentDate(rs.getTimestamp("payment_date"));
            payment.setCreatedAt(rs.getTimestamp("created_at"));

            return payment;
        };
    }
}
