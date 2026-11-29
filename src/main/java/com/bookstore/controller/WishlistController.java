package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.service.WishlistService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/wishlist")
public class WishlistController {

	private final WishlistService wishlistService;

	@Autowired
	public WishlistController(WishlistService wishlistService) {
		this.wishlistService = wishlistService;
	}

	// Check customer authentication
	private boolean isCustomer(HttpSession session) {

		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("userRole");

		return userId != null && "USER".equals(role);
	}

	// 1. View customer wishlist
	@GetMapping("/view")
	public String viewWishlist(HttpSession session, Model model) {

		if (!isCustomer(session)) {

			if (session.getAttribute("userId") == null) {
				return "redirect:/auth/login";
			}

			return "redirect:/auth/access-denied";
		}

		Integer userId = (Integer) session.getAttribute("userId");

		model.addAttribute("wishlistItems", wishlistService.getWishlistItems(userId));

		model.addAttribute("wishlistCount", wishlistService.getWishlistItemCount(userId));

		return "wishlist";
	}

	// 2. Add book to wishlist
	@PostMapping("/add/{bookId}")
	public String addToWishlist(@PathVariable("bookId") int bookId, HttpSession session,
			RedirectAttributes redirectAttributes) {

		if (!isCustomer(session)) {

			if (session.getAttribute("userId") == null) {
				return "redirect:/auth/login";
			}

			return "redirect:/auth/access-denied";
		}

		Integer userId = (Integer) session.getAttribute("userId");

		try {

			wishlistService.addToWishlist(userId, bookId);

			redirectAttributes.addFlashAttribute("successMessage", "Book added to your wishlist!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		// Redirect back to the same book details page
		return "redirect:/books/details/" + bookId;
	}

	// 3. Remove book from wishlist
	@PostMapping("/remove/{bookId}")
	public String removeFromWishlist(@PathVariable("bookId") int bookId, HttpSession session,
			RedirectAttributes redirectAttributes) {

		if (!isCustomer(session)) {

			if (session.getAttribute("userId") == null) {
				return "redirect:/auth/login";
			}

			return "redirect:/auth/access-denied";
		}

		Integer userId = (Integer) session.getAttribute("userId");

		try {

			wishlistService.removeFromWishlist(userId, bookId);

			redirectAttributes.addFlashAttribute("successMessage", "Book removed from your wishlist!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/wishlist/view";
	}

	// 4. Move book to shopping cart
	@PostMapping("/move-to-cart/{bookId}")
	public String moveToCart(@PathVariable("bookId") int bookId, HttpSession session,
			RedirectAttributes redirectAttributes) {

		if (!isCustomer(session)) {

			if (session.getAttribute("userId") == null) {
				return "redirect:/auth/login";
			}

			return "redirect:/auth/access-denied";
		}

		Integer userId = (Integer) session.getAttribute("userId");

		try {

			wishlistService.moveToCart(userId, bookId);

			redirectAttributes.addFlashAttribute("successMessage", "Book moved to your shopping cart!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/wishlist/view";
	}

	// 5. Clear wishlist
	@PostMapping("/clear")
	public String clearWishlist(HttpSession session, RedirectAttributes redirectAttributes) {

		if (!isCustomer(session)) {

			if (session.getAttribute("userId") == null) {
				return "redirect:/auth/login";
			}

			return "redirect:/auth/access-denied";
		}

		Integer userId = (Integer) session.getAttribute("userId");

		try {

			wishlistService.clearWishlist(userId);

			redirectAttributes.addFlashAttribute("successMessage", "Your wishlist has been cleared!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", "Unable to clear your wishlist.");
		}

		return "redirect:/wishlist/view";
	}
}