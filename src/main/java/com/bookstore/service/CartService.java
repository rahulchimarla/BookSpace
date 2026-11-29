package com.bookstore.service;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.CartDAO;
import com.bookstore.model.Cart;
import com.bookstore.model.CartItem;

@Service
public class CartService {

	private final CartDAO cartDAO;

	@Autowired
	public CartService(CartDAO cartDAO) {
		this.cartDAO = cartDAO;
	}

	// Get Existing Cart or Create New Cart
	@Transactional
	public Cart getOrCreateCart(int userId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID");
		}

		Cart cart = cartDAO.getCartByUserId(userId);

		if (cart != null) {
			return cart;
		}

		try {
			int cartId = cartDAO.createCart(userId);
			return cartDAO.getCartById(cartId);

		} catch (DuplicateKeyException e) {
			// Another request may have created the cart.
			Cart existingCart = cartDAO.getCartByUserId(userId);

			if (existingCart != null) {
				return existingCart;
			}

			throw e;
		}
	}

	// Add Book To Cart
	@Transactional
	public boolean addToCart(int userId, int bookId, int quantity) {

		if (bookId <= 0 || quantity <= 0) {
			throw new IllegalArgumentException("Invalid book ID or quantity");
		}

		int stock = cartDAO.getBookStock(bookId);

		if (stock <= 0) {
			throw new IllegalArgumentException("This book is out of stock");
		}

		Cart cart = getOrCreateCart(userId);

		int existingQuantity = cartDAO.getExistingQuantity(cart.getCartId(), bookId);

		if (existingQuantity + quantity > stock) {
			throw new IllegalArgumentException("Only " + stock + " copies are available");
		}

		return cartDAO.addCartItem(cart.getCartId(), bookId, quantity) > 0;
	}

	// Get Cart Items
	public List<CartItem> getCartItems(int userId) {

		Cart cart = getOrCreateCart(userId);

		return cartDAO.getCartItems(cart.getCartId());
	}

	// Update Cart Item Quantity
	@Transactional
	public boolean updateQuantity(int userId, int cartItemId, int quantity) {

		if (cartItemId <= 0 || quantity <= 0) {
			throw new IllegalArgumentException("Invalid cart item ID or quantity");
		}

		Cart cart = getOrCreateCart(userId);

		Integer bookId = cartDAO.getBookIdFromCartItem(cart.getCartId(), cartItemId);

		if (bookId == null) {
			throw new IllegalArgumentException("Cart item not found");
		}

		int stock = cartDAO.getBookStock(bookId);

		if (quantity > stock) {
			throw new IllegalArgumentException("Only " + stock + " copies are available");
		}

		return cartDAO.updateCartItemQuantity(cart.getCartId(), cartItemId, quantity) > 0;
	}

	// Remove Item From Cart
	@Transactional
	public boolean removeItem(int userId, int cartItemId) {

		if (cartItemId <= 0) {
			throw new IllegalArgumentException("Invalid cart item ID");
		}

		Cart cart = getOrCreateCart(userId);

		return cartDAO.removeCartItem(cart.getCartId(), cartItemId) > 0;
	}

	// Calculate Cart Total
	public BigDecimal getCartTotal(int userId) {

		Cart cart = getOrCreateCart(userId);

		return cartDAO.getCartTotal(cart.getCartId());
	}

	// Clear Cart
	@Transactional
	public boolean clearCart(int userId) {

		Cart cart = getOrCreateCart(userId);

		cartDAO.clearCart(cart.getCartId());

		return true;
	}
}