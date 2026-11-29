package com.bookstore.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Wishlist;
import com.bookstore.model.WishlistItem;

@Repository
public class WishlistDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public WishlistDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// 1. Create wishlist for customer
	public int createWishlist(int userId) {

		String sql = "INSERT INTO wishlists (user_id) VALUES (?)";

		return jdbcTemplate.update(sql, userId);
	}

	// 2. Get wishlist by customer ID
	public Wishlist getWishlistByUserId(int userId) {

		String sql = "SELECT * FROM wishlists WHERE user_id = ?";

		List<Wishlist> wishlists = jdbcTemplate.query(sql, wishlistRowMapper(), userId);

		return wishlists.isEmpty() ? null : wishlists.get(0);
	}

	// 3. Get wishlist ID or create one if it does not exist
	public int getOrCreateWishlistId(int userId) {

		Wishlist wishlist = getWishlistByUserId(userId);

		if (wishlist != null) {
			return wishlist.getWishlistId();
		}

		createWishlist(userId);

		Wishlist newWishlist = getWishlistByUserId(userId);

		return newWishlist.getWishlistId();
	}

	// 4. Add book to wishlist
	public int addWishlistItem(int wishlistId, int bookId) {

		String sql = "INSERT INTO wishlist_items " + "(wishlist_id, book_id) VALUES (?, ?)";

		return jdbcTemplate.update(sql, wishlistId, bookId);
	}

	// 5. Get all wishlist books with book details
	public List<WishlistItem> getWishlistItems(int wishlistId) {

		String sql = "SELECT wi.*, b.title, b.isbn, b.price, b.stock " + "FROM wishlist_items wi "
				+ "INNER JOIN books b ON wi.book_id = b.book_id " + "WHERE wi.wishlist_id = ? "
				+ "ORDER BY wi.added_at DESC";

		return jdbcTemplate.query(sql, wishlistItemRowMapper(), wishlistId);
	}

	// 6. Check whether book already exists in wishlist
	public boolean isBookInWishlist(int wishlistId, int bookId) {

		String sql = "SELECT COUNT(*) FROM wishlist_items " + "WHERE wishlist_id = ? AND book_id = ?";

		Integer count = jdbcTemplate.queryForObject(sql, Integer.class, wishlistId, bookId);

		return count != null && count > 0;
	}

	// 7. Remove book from wishlist
	public int removeWishlistItem(int wishlistId, int bookId) {

		String sql = "DELETE FROM wishlist_items " + "WHERE wishlist_id = ? AND book_id = ?";

		return jdbcTemplate.update(sql, wishlistId, bookId);
	}

	// 8. Remove all wishlist items
	public int clearWishlist(int wishlistId) {

		String sql = "DELETE FROM wishlist_items WHERE wishlist_id = ?";

		return jdbcTemplate.update(sql, wishlistId);
	}

	// 9. Get wishlist item count
	public int getWishlistItemCount(int wishlistId) {

		String sql = "SELECT COUNT(*) FROM wishlist_items " + "WHERE wishlist_id = ?";

		Integer count = jdbcTemplate.queryForObject(sql, Integer.class, wishlistId);

		return count == null ? 0 : count;
	}

	// 10. Wishlist RowMapper
	private RowMapper<Wishlist> wishlistRowMapper() {

		return (rs, rowNum) -> {

			Wishlist wishlist = new Wishlist();

			wishlist.setWishlistId(rs.getInt("wishlist_id"));
			wishlist.setUserId(rs.getInt("user_id"));
			wishlist.setCreatedAt(rs.getTimestamp("created_at"));

			return wishlist;
		};
	}

	// 11. WishlistItem RowMapper
	private RowMapper<WishlistItem> wishlistItemRowMapper() {

		return (rs, rowNum) -> {

			WishlistItem item = new WishlistItem();

			item.setWishlistItemId(rs.getInt("wishlist_item_id"));
			item.setWishlistId(rs.getInt("wishlist_id"));
			item.setBookId(rs.getInt("book_id"));
			item.setBookTitle(rs.getString("title"));
			item.setIsbn(rs.getString("isbn"));
			item.setPrice(rs.getDouble("price"));
			item.setStock(rs.getInt("stock"));
			item.setAddedAt(rs.getTimestamp("added_at"));

			return item;
		};
	}
}