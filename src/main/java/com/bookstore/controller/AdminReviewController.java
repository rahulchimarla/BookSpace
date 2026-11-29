package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.Review;
import com.bookstore.service.ReviewService;

@Controller
@RequestMapping("/admin/reviews")
public class AdminReviewController {

	private final ReviewService reviewService;

	@Autowired
	public AdminReviewController(ReviewService reviewService) {
		this.reviewService = reviewService;
	}

	// 1. Display all customer reviews
	@GetMapping
	public String showAllReviews(Model model) {

		model.addAttribute("reviews", reviewService.getAllReviews());

		return "admin-reviews";
	}

	// 2. Delete customer review (Admin)
	@PostMapping("/delete/{id}")
	public String deleteReview(@PathVariable("id") int reviewId, RedirectAttributes redirectAttributes) {

		try {

			// Get review details
			Review review = reviewService.getReviewById(reviewId);

			// Delete review using its actual owner ID
			reviewService.deleteReview(reviewId, review.getUserId());

			redirectAttributes.addFlashAttribute("successMessage", "Customer review deleted successfully!");

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage", "Unable to delete review. Review may not exist.");

		}

		return "redirect:/admin/reviews";
	}
}