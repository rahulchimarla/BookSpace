package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.service.PaymentService;

@Controller
@RequestMapping("/admin/payments")
public class AdminPaymentController {

	private final PaymentService paymentService;

	@Autowired
	public AdminPaymentController(PaymentService paymentService) {
		this.paymentService = paymentService;
	}

	// Display all payments
	@GetMapping
	public String viewPayments(Model model) {

		model.addAttribute("payments", paymentService.getAllPayments());

		return "admin-payments";
	}

	// Mark COD payment as paid
	@PostMapping("/mark-paid")
	public String markPaymentAsPaid(@RequestParam("paymentId") int paymentId, RedirectAttributes redirectAttributes) {

		try {
			paymentService.markPaymentAsPaid(paymentId);

			redirectAttributes.addFlashAttribute("successMessage", "Payment successfully marked as PAID.");

		} catch (IllegalArgumentException | IllegalStateException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/admin/payments";
	}
}