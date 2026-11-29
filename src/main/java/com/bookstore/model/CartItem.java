package com.bookstore.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class CartItem {

	private int cartItemId;
	private int cartId;
	private int bookId;
	private String bookTitle;
	private BigDecimal price;
	private int quantity;
	private BigDecimal subtotal;
	private Timestamp addedAt;

	public CartItem() {
		super();
	}

	public CartItem(int cartItemId, int cartId, int bookId, String bookTitle, BigDecimal price, int quantity,
			BigDecimal subtotal, Timestamp addedAt) {
		super();
		this.cartItemId = cartItemId;
		this.cartId = cartId;
		this.bookId = bookId;
		this.bookTitle = bookTitle;
		this.price = price;
		this.quantity = quantity;
		this.subtotal = subtotal;
		this.addedAt = addedAt;
	}

	public int getCartItemId() {
		return cartItemId;
	}

	public void setCartItemId(int cartItemId) {
		this.cartItemId = cartItemId;
	}

	public int getCartId() {
		return cartId;
	}

	public void setCartId(int cartId) {
		this.cartId = cartId;
	}

	public int getBookId() {
		return bookId;
	}

	public void setBookId(int bookId) {
		this.bookId = bookId;
	}

	public String getBookTitle() {
		return bookTitle;
	}

	public void setBookTitle(String bookTitle) {
		this.bookTitle = bookTitle;
	}

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public BigDecimal getSubtotal() {
		return subtotal;
	}

	public void setSubtotal(BigDecimal subtotal) {
		this.subtotal = subtotal;
	}

	public Timestamp getAddedAt() {
		return addedAt;
	}

	public void setAddedAt(Timestamp addedAt) {
		this.addedAt = addedAt;
	}
}