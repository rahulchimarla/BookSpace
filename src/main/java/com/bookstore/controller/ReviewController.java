package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.Review;
import com.bookstore.service.ReviewService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/reviews")
public class ReviewController {

	private final ReviewService reviewService;

	@Autowired
	public ReviewController(ReviewService reviewService) {
		this.reviewService = reviewService;
	}

	// 1. Add a new review
	@PostMapping("/add")
	public String addReview(@RequestParam("bookId") int bookId, @RequestParam("rating") int rating,
			@RequestParam(value = "reviewText", required = false) String reviewText, HttpSession session,
			RedirectAttributes redirectAttributes) {

		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("userRole");

		if (userId == null) {
			return "redirect:/auth/login";
		}

		if (!"USER".equals(role)) {
			return "redirect:/auth/access-denied";
		}

		try {
			Review review = new Review();

			review.setUserId(userId);
			review.setBookId(bookId);
			review.setRating(rating);
			review.setReviewText(reviewText);

			reviewService.addReview(review);

			redirectAttributes.addFlashAttribute("successMessage", "Review submitted successfully!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/books/details/" + bookId;
	}

	// 2. Open edit review page
	@GetMapping("/edit/{id}")
	public String editReview(@PathVariable("id") int reviewId, HttpSession session, Model model,
			RedirectAttributes redirectAttributes) {

		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("userRole");

		if (userId == null) {
			return "redirect:/auth/login";
		}

		if (!"USER".equals(role)) {
			return "redirect:/auth/access-denied";
		}

		try {
			Review review = reviewService.getReviewById(reviewId);

			if (review.getUserId() != userId) {
				return "redirect:/auth/access-denied";
			}

			model.addAttribute("review", review);

			return "edit-review";

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", "Review not found.");

			return "redirect:/books/list";
		}
	}

	// 3. Update review
	@PostMapping("/update")
	public String updateReview(@RequestParam("reviewId") int reviewId, @RequestParam("bookId") int bookId,
			@RequestParam("rating") int rating, @RequestParam(value = "reviewText", required = false) String reviewText,
			HttpSession session, RedirectAttributes redirectAttributes) {

		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("userRole");

		if (userId == null) {
			return "redirect:/auth/login";
		}

		if (!"USER".equals(role)) {
			return "redirect:/auth/access-denied";
		}

		try {
			Review review = new Review();

			review.setReviewId(reviewId);
			review.setUserId(userId);
			review.setBookId(bookId);
			review.setRating(rating);
			review.setReviewText(reviewText);

			reviewService.updateReview(review);

			redirectAttributes.addFlashAttribute("successMessage", "Review updated successfully!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/books/details/" + bookId;
	}

	// 4. Delete review
	@PostMapping("/delete/{id}")
	public String deleteReview(@PathVariable("id") int reviewId, @RequestParam("bookId") int bookId,
			HttpSession session, RedirectAttributes redirectAttributes) {

		Integer userId = (Integer) session.getAttribute("userId");
		String role = (String) session.getAttribute("userRole");

		if (userId == null) {
			return "redirect:/auth/login";
		}

		if (!"USER".equals(role)) {
			return "redirect:/auth/access-denied";
		}

		try {
			reviewService.deleteReview(reviewId, userId);

			redirectAttributes.addFlashAttribute("successMessage", "Review deleted successfully!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/books/details/" + bookId;
	}
}