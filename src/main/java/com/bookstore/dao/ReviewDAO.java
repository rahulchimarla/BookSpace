package com.bookstore.dao;

import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Review;

@Repository
public class ReviewDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public ReviewDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// 1. Save a new review
	public int saveReview(Review review) {

		String sql = "INSERT INTO reviews " + "(user_id, book_id, rating, review_text) " + "VALUES (?, ?, ?, ?)";

		return jdbcTemplate.update(sql, review.getUserId(), review.getBookId(), review.getRating(),
				review.getReviewText());
	}

	// 2. Get reviews for a particular book with customer names
	public List<Review> getReviewsByBookId(int bookId) {

		String sql = "SELECT r.*, u.name AS user_name, " + "b.title AS book_title " + "FROM reviews r "
				+ "INNER JOIN users u ON r.user_id = u.user_id " + "INNER JOIN books b ON r.book_id = b.book_id "
				+ "WHERE r.book_id = ? " + "ORDER BY r.created_at DESC";

		return jdbcTemplate.query(sql, reviewRowMapper(), bookId);
	}

	// 3. Get all reviews with customer names and book titles
	public List<Review> getAllReviews() {

		String sql = "SELECT r.*, u.name AS user_name, " + "b.title AS book_title " + "FROM reviews r "
				+ "INNER JOIN users u ON r.user_id = u.user_id " + "INNER JOIN books b ON r.book_id = b.book_id "
				+ "ORDER BY r.created_at DESC";

		return jdbcTemplate.query(sql, reviewRowMapper());
	}

	// 4. Get review by review ID
	public Review getReviewById(int reviewId) {

		String sql = "SELECT * FROM reviews WHERE review_id = ?";

		return jdbcTemplate.queryForObject(sql, reviewRowMapper(), reviewId);
	}

	// 5. Get review by customer and book
	public Review getReviewByUserAndBook(int userId, int bookId) {

		String sql = "SELECT * FROM reviews " + "WHERE user_id = ? AND book_id = ?";

		List<Review> reviews = jdbcTemplate.query(sql, reviewRowMapper(), userId, bookId);

		return reviews.isEmpty() ? null : reviews.get(0);
	}

	// 6. Update review
	public int updateReview(Review review) {

		String sql = "UPDATE reviews SET " + "rating = ?, review_text = ? " + "WHERE review_id = ? AND user_id = ?";

		return jdbcTemplate.update(sql, review.getRating(), review.getReviewText(), review.getReviewId(),
				review.getUserId());
	}

	// 7. Delete customer's own review
	public int deleteReview(int reviewId, int userId) {

		String sql = "DELETE FROM reviews " + "WHERE review_id = ? AND user_id = ?";

		return jdbcTemplate.update(sql, reviewId, userId);
	}

	// 8. Calculate average rating
	public double getAverageRating(int bookId) {

		String sql = "SELECT COALESCE(AVG(rating), 0) " + "FROM reviews WHERE book_id = ?";

		return jdbcTemplate.queryForObject(sql, Double.class, bookId);
	}

	// 9. Get total review count
	public int getReviewCount(int bookId) {

		String sql = "SELECT COUNT(*) " + "FROM reviews WHERE book_id = ?";

		return jdbcTemplate.queryForObject(sql, Integer.class, bookId);
	}

	// 10. Common RowMapper
	private RowMapper<Review> reviewRowMapper() {

		return (rs, rowNum) -> {

			Review review = new Review();

			review.setReviewId(rs.getInt("review_id"));
			review.setUserId(rs.getInt("user_id"));
			review.setBookId(rs.getInt("book_id"));
			review.setRating(rs.getInt("rating"));
			review.setReviewText(rs.getString("review_text"));
			review.setCreatedAt(rs.getTimestamp("created_at"));
			review.setUpdatedAt(rs.getTimestamp("updated_at"));

			ResultSetMetaData metaData = rs.getMetaData();

			if (hasColumn(metaData, "user_name")) {
				review.setUserName(rs.getString("user_name"));
			}

			if (hasColumn(metaData, "book_title")) {
				review.setBookTitle(rs.getString("book_title"));
			}

			return review;
		};
	}

	// 11. Check whether a column exists
	private boolean hasColumn(ResultSetMetaData metaData, String columnName) throws SQLException {

		for (int i = 1; i <= metaData.getColumnCount(); i++) {

			if (columnName.equalsIgnoreCase(metaData.getColumnLabel(i))) {

				return true;
			}
		}

		return false;
	}
}