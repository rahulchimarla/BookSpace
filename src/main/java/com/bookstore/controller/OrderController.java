package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.Order;
import com.bookstore.model.Payment;
import com.bookstore.service.OrderService;
import com.bookstore.service.PaymentService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/orders")
public class OrderController {

    private final OrderService orderService;
    private final PaymentService paymentService;

    @Autowired
    public OrderController(OrderService orderService,
                           PaymentService paymentService) {
        this.orderService = orderService;
        this.paymentService = paymentService;
    }

    // Place a new order
    @PostMapping("/place")
    public String placeOrder(
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Object userIdObject = session.getAttribute("userId");

        if (userIdObject == null) {
            return "redirect:/auth/login";
        }

        int userId = (Integer) userIdObject;

        try {
            int orderId = orderService.placeOrder(userId);

            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Your order has been placed successfully!");

            return "redirect:/orders/details/" + orderId;

        } catch (IllegalArgumentException | IllegalStateException e) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", e.getMessage());

            return "redirect:/cart/view";
        }
    }

    // View customer's orders
    @GetMapping("/my-orders")
    public String viewMyOrders(
            HttpSession session,
            Model model) {

        Object userIdObject = session.getAttribute("userId");

        if (userIdObject == null) {
            return "redirect:/auth/login";
        }

        int userId = (Integer) userIdObject;

        model.addAttribute(
                "orders",
                orderService.getOrdersByUserId(userId));

        return "my-orders";
    }

    // Cancel customer's own order
    @PostMapping("/cancel/{id}")
    public String cancelOrder(
            @PathVariable("id") int orderId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Object userIdObject = session.getAttribute("userId");

        if (userIdObject == null) {
            return "redirect:/auth/login";
        }

        String role = (String) session.getAttribute("userRole");

        if (!"USER".equals(role)) {
            return "redirect:/auth/access-denied";
        }

        int userId = (Integer) userIdObject;

        try {
            orderService.cancelOrder(orderId, userId);

            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Your order has been cancelled successfully.");

        } catch (IllegalArgumentException | IllegalStateException e) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", e.getMessage());
        }

        return "redirect:/orders/my-orders";
    }

    // View order details and payment information
    @GetMapping("/details/{id}")
    public String viewOrderDetails(
            @PathVariable("id") int orderId,
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        Object userIdObject = session.getAttribute("userId");

        if (userIdObject == null) {
            return "redirect:/auth/login";
        }

        int userId = (Integer) userIdObject;

        try {
            Order order = orderService.getOrderById(orderId);

            String role = (String) session.getAttribute("userRole");

            // Customers can only view their own orders
            if (!"ADMIN".equals(role)
                    && order.getUserId() != userId) {

                return "redirect:/auth/access-denied";
            }

            model.addAttribute("order", order);

            model.addAttribute(
                    "orderItems",
                    orderService.getOrderItems(orderId));

            // Get payment information
            Payment payment = null;

            try {
                payment = paymentService.getPaymentByOrderId(orderId);

            } catch (EmptyResultDataAccessException e) {
                // Older orders may not have payment records
            }

            model.addAttribute("payment", payment);

            return "order-details";

        } catch (EmptyResultDataAccessException e) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Order not found.");

            return "redirect:/orders/my-orders";
        }
    }
}