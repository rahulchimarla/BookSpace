package com.bookstore.model;

public class Book {

	private int bookId;
	private String title;
	private String isbn;
	private double price;
	private int stock;
	private String description;
	private int authorId;
	private int categoryId;

	// Default Constructor
	public Book() {

	}

	// Parameterized Constructor
	public Book(int bookId, String title, String isbn, double price, int stock, String description, int authorId,
			int categoryId) {

		this.bookId = bookId;
		this.title = title;
		this.isbn = isbn;
		this.price = price;
		this.stock = stock;
		this.description = description;
		this.authorId = authorId;
		this.categoryId = categoryId;
	}

	// Getters and Setters

	public int getBookId() {
		return bookId;
	}

	public void setBookId(int bookId) {
		this.bookId = bookId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getIsbn() {
		return isbn;
	}

	public void setIsbn(String isbn) {
		this.isbn = isbn;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public int getStock() {
		return stock;
	}

	public void setStock(int stock) {
		this.stock = stock;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public int getAuthorId() {
		return authorId;
	}

	public void setAuthorId(int authorId) {
		this.authorId = authorId;
	}

	public int getCategoryId() {
		return categoryId;
	}

	public void setCategoryId(int categoryId) {
		this.categoryId = categoryId;
	}
}