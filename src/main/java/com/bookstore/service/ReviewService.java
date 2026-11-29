package com.bookstore.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.ReviewDAO;
import com.bookstore.model.Review;

@Service
public class ReviewService {

	private final ReviewDAO reviewDAO;

	@Autowired
	public ReviewService(ReviewDAO reviewDAO) {
		this.reviewDAO = reviewDAO;
	}

	// 1. Add a new review
	@Transactional
	public void addReview(Review review) {

		validateReview(review);

		Review existingReview = reviewDAO.getReviewByUserAndBook(review.getUserId(), review.getBookId());

		if (existingReview != null) {
			throw new IllegalArgumentException("You have already reviewed this book.");
		}

		reviewDAO.saveReview(review);
	}

	// 2. Get reviews for a particular book
	public List<Review> getReviewsByBookId(int bookId) {

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID.");
		}

		return reviewDAO.getReviewsByBookId(bookId);
	}

	// 3. Get all reviews
	public List<Review> getAllReviews() {
		return reviewDAO.getAllReviews();
	}

	// 4. Get review by ID
	public Review getReviewById(int reviewId) {

		if (reviewId <= 0) {
			throw new IllegalArgumentException("Invalid review ID.");
		}

		return reviewDAO.getReviewById(reviewId);
	}

	// 5. Update customer's own review
	@Transactional
	public void updateReview(Review review) {

		validateReview(review);

		if (review.getReviewId() <= 0) {
			throw new IllegalArgumentException("Invalid review ID.");
		}

		int rows = reviewDAO.updateReview(review);

		if (rows == 0) {
			throw new IllegalArgumentException("Review not found or you are not authorized to update it.");
		}
	}

	// 6. Delete customer's own review
	@Transactional
	public void deleteReview(int reviewId, int userId) {

		if (reviewId <= 0 || userId <= 0) {
			throw new IllegalArgumentException("Invalid review or user ID.");
		}

		int rows = reviewDAO.deleteReview(reviewId, userId);

		if (rows == 0) {
			throw new IllegalArgumentException("Review not found or you are not authorized to delete it.");
		}
	}

	// 7. Get average rating
	public double getAverageRating(int bookId) {

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID.");
		}

		return reviewDAO.getAverageRating(bookId);
	}

	// 8. Get total review count
	public int getReviewCount(int bookId) {

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID.");
		}

		return reviewDAO.getReviewCount(bookId);
	}

	// 9. Validate review details
	private void validateReview(Review review) {

		if (review == null) {
			throw new IllegalArgumentException("Review cannot be empty.");
		}

		if (review.getUserId() <= 0) {
			throw new IllegalArgumentException("Invalid user ID.");
		}

		if (review.getBookId() <= 0) {
			throw new IllegalArgumentException("Invalid book ID.");
		}

		if (review.getRating() < 1 || review.getRating() > 5) {
			throw new IllegalArgumentException("Rating must be between 1 and 5.");
		}

		if (review.getReviewText() != null && review.getReviewText().length() > 2000) {
			throw new IllegalArgumentException("Review cannot exceed 2000 characters.");
		}
	}
}