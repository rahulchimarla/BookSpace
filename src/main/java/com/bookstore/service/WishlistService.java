package com.bookstore.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.WishlistDAO;
import com.bookstore.model.WishlistItem;

@Service
public class WishlistService {

	private final WishlistDAO wishlistDAO;
	private final CartService cartService;

	@Autowired
	public WishlistService(WishlistDAO wishlistDAO, CartService cartService) {

		this.wishlistDAO = wishlistDAO;
		this.cartService = cartService;
	}

	// 1. Add book to wishlist
	@Transactional
	public void addToWishlist(int userId, int bookId) {

		validateIds(userId, bookId);

		int wishlistId = wishlistDAO.getOrCreateWishlistId(userId);

		if (wishlistDAO.isBookInWishlist(wishlistId, bookId)) {
			throw new IllegalArgumentException("This book is already in your wishlist.");
		}

		try {
			wishlistDAO.addWishlistItem(wishlistId, bookId);

		} catch (DuplicateKeyException e) {
			throw new IllegalArgumentException("This book is already in your wishlist.");
		}
	}

	// 2. Get customer's wishlist
	public List<WishlistItem> getWishlistItems(int userId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID.");
		}

		int wishlistId = wishlistDAO.getOrCreateWishlistId(userId);

		return wishlistDAO.getWishlistItems(wishlistId);
	}

	// 3. Remove book from wishlist
	@Transactional
	public void removeFromWishlist(int userId, int bookId) {

		validateIds(userId, bookId);

		int wishlistId = wishlistDAO.getOrCreateWishlistId(userId);

		int rows = wishlistDAO.removeWishlistItem(wishlistId, bookId);

		if (rows == 0) {
			throw new IllegalArgumentException("Book not found in your wishlist.");
		}
	}

	// 4. Clear customer's wishlist
	@Transactional
	public void clearWishlist(int userId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID.");
		}

		int wishlistId = wishlistDAO.getOrCreateWishlistId(userId);

		wishlistDAO.clearWishlist(wishlistId);
	}

	// 5. Get wishlist count
	public int getWishlistItemCount(int userId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID.");
		}

		int wishlistId = wishlistDAO.getOrCreateWishlistId(userId);

		return wishlistDAO.getWishlistItemCount(wishlistId);
	}

	// 6. Move book to shopping cart
	@Transactional
	public void moveToCart(int userId, int bookId) {

		validateIds(userId, bookId);

		int wishlistId = wishlistDAO.getOrCreateWishlistId(userId);

		if (!wishlistDAO.isBookInWishlist(wishlistId, bookId)) {
			throw new IllegalArgumentException("Book not found in your wishlist.");
		}

		// Add one copy to the existing shopping cart
		cartService.addToCart(userId, bookId, 1);

		// Remove from wishlist only after successful cart addition
		wishlistDAO.removeWishlistItem(wishlistId, bookId);
	}

	// 7. Validate IDs
	private void validateIds(int userId, int bookId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID.");
		}

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID.");
		}
	}
}