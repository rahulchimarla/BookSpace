package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.service.CartService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/cart")
public class CartController {

	private final CartService cartService;

	@Autowired
	public CartController(CartService cartService) {
		this.cartService = cartService;
	}

	// View Cart
	@GetMapping("/view")
	public String viewCart(HttpSession session, org.springframework.ui.Model model) {

		Integer userId = getSessionUserId(session);

		if (userId == null) {
			return "redirect:/auth/login";
		}

		model.addAttribute("cartItems", cartService.getCartItems(userId));

		model.addAttribute("cartTotal", cartService.getCartTotal(userId));

		return "cart";
	}

	// Add Book To Cart
	@PostMapping("/add")
	public String addToCart(@RequestParam("bookId") int bookId,
			@RequestParam(value = "quantity", defaultValue = "1") int quantity, HttpSession session,
			RedirectAttributes redirectAttributes) {

		Integer userId = getSessionUserId(session);

		if (userId == null) {
			return "redirect:/auth/login";
		}

		try {
			cartService.addToCart(userId, bookId, quantity);

			redirectAttributes.addFlashAttribute("successMessage", "Book added to your cart successfully!");

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/cart/view";
	}

	// Update Cart Quantity
	@PostMapping("/update")
	public String updateQuantity(@RequestParam("cartItemId") int cartItemId, @RequestParam("quantity") int quantity,
			HttpSession session, RedirectAttributes redirectAttributes) {

		Integer userId = getSessionUserId(session);

		if (userId == null) {
			return "redirect:/auth/login";
		}

		try {
			cartService.updateQuantity(userId, cartItemId, quantity);

			redirectAttributes.addFlashAttribute("successMessage", "Cart quantity updated successfully!");

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/cart/view";
	}

	// Remove Cart Item
	@PostMapping("/remove")
	public String removeItem(@RequestParam("cartItemId") int cartItemId, HttpSession session,
			RedirectAttributes redirectAttributes) {

		Integer userId = getSessionUserId(session);

		if (userId == null) {
			return "redirect:/auth/login";
		}

		try {
			cartService.removeItem(userId, cartItemId);

			redirectAttributes.addFlashAttribute("successMessage", "Book removed from your cart!");

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/cart/view";
	}

	// Clear Cart
	@PostMapping("/clear")
	public String clearCart(HttpSession session, RedirectAttributes redirectAttributes) {

		Integer userId = getSessionUserId(session);

		if (userId == null) {
			return "redirect:/auth/login";
		}

		try {
			cartService.clearCart(userId);

			redirectAttributes.addFlashAttribute("successMessage", "Shopping cart cleared successfully!");

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/cart/view";
	}

	// Get Logged-In User ID
	private Integer getSessionUserId(HttpSession session) {

		Object userId = session.getAttribute("userId");

		if (userId instanceof Integer) {
			return (Integer) userId;
		}

		return null;
	}
}