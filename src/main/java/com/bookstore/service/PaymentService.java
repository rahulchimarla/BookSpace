
package com.bookstore.service;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.PaymentDAO;
import com.bookstore.model.Payment;

@Service
public class PaymentService {

    private final PaymentDAO paymentDAO;

    @Autowired
    public PaymentService(PaymentDAO paymentDAO) {
        this.paymentDAO = paymentDAO;
    }

    // Create COD payment
    @Transactional
    public boolean createCODPayment(int orderId, BigDecimal amount) {

        if (orderId <= 0) {
            throw new IllegalArgumentException("Invalid order ID.");
        }

        if (amount == null || amount.signum() <= 0) {
            throw new IllegalArgumentException("Invalid payment amount.");
        }

        // Prevent duplicate payment records
        try {
            paymentDAO.getPaymentByOrderId(orderId);

            throw new IllegalStateException(
                    "Payment record already exists for this order.");

        } catch (EmptyResultDataAccessException e) {
            // No payment exists, so creation can continue.
        }

        Payment payment = new Payment();

        payment.setOrderId(orderId);
        payment.setPaymentMethod("COD");
        payment.setPaymentStatus("PENDING");
        payment.setAmount(amount);
        payment.setTransactionReference(null);

        return paymentDAO.savePayment(payment) == 1;
    }

    // Get payment by order ID
    public Payment getPaymentByOrderId(int orderId) {

        if (orderId <= 0) {
            throw new IllegalArgumentException("Invalid order ID.");
        }

        return paymentDAO.getPaymentByOrderId(orderId);
    }

    // Get all payments (Admin)
    public List<Payment> getAllPayments() {
        return paymentDAO.getAllPayments();
    }

    // Mark COD payment as paid
    @Transactional
    public void markPaymentAsPaid(int paymentId) {

        if (paymentId <= 0) {
            throw new IllegalArgumentException("Invalid payment ID.");
        }

        Payment payment = paymentDAO.getPaymentById(paymentId);

        if (!"COD".equals(payment.getPaymentMethod())) {
            throw new IllegalStateException(
                    "Only COD payments can be marked as paid manually.");
        }

        if (!"PENDING".equals(payment.getPaymentStatus())) {
            throw new IllegalStateException(
                    "Only pending payments can be marked as paid.");
        }

        int updatedRows = paymentDAO.updatePaymentStatus(
                paymentId, "PAID");

        if (updatedRows != 1) {
            throw new IllegalStateException(
                    "Unable to update payment status.");
        }
    }
}
