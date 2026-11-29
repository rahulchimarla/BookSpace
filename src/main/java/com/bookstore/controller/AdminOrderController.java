package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.service.OrderService;

@Controller
@RequestMapping("/admin/orders")
public class AdminOrderController {

	private final OrderService orderService;

	@Autowired
	public AdminOrderController(OrderService orderService) {
		this.orderService = orderService;
	}

	// Display all customer orders
	@GetMapping
	public String viewAllOrders(Model model) {

		model.addAttribute("orders", orderService.getAllOrders());

		return "admin-orders";
	}

	// Update order status
	@PostMapping("/update-status")
	public String updateOrderStatus(@RequestParam("orderId") int orderId, @RequestParam("status") String status,
			RedirectAttributes redirectAttributes) {

		try {

			orderService.updateOrderStatus(orderId, status);

			redirectAttributes.addFlashAttribute("successMessage", "Order status updated successfully!");

		} catch (IllegalArgumentException | IllegalStateException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/admin/orders";
	}
}