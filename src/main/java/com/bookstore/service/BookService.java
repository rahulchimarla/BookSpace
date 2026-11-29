package com.bookstore.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.BookDAO;
import com.bookstore.model.Book;

@Service
public class BookService {

	private final BookDAO bookDAO;

	private static final int LOW_STOCK_LIMIT = 5;

	@Autowired
	public BookService(BookDAO bookDAO) {
		this.bookDAO = bookDAO;
	}

	// 1. Add a new book
	@Transactional
	public boolean addBook(Book book) {

		validateBook(book);

		int result = bookDAO.saveBook(book);

		return result > 0;
	}

	// 2. Get all books
	public List<Book> getAllBooks() {

		return bookDAO.getAllBooks();
	}

	// 3. Get book by ID
	public Book getBookById(int bookId) {

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID");
		}

		return bookDAO.getBookById(bookId);
	}

	// 4. Update existing book
	@Transactional
	public boolean updateBook(Book book) {

		if (book.getBookId() <= 0) {
			throw new IllegalArgumentException("Invalid book ID");
		}

		validateBook(book);

		int result = bookDAO.updateBook(book);

		return result > 0;
	}

	// 5. Delete book
	@Transactional
	public boolean deleteBook(int bookId) {

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID");
		}

		int result = bookDAO.deleteBook(bookId);

		return result > 0;
	}

	// 6. Search books
	public List<Book> searchBooks(String keyword) {

		if (keyword == null || keyword.trim().isEmpty()) {
			return bookDAO.getAllBooks();
		}

		return bookDAO.searchBooks(keyword.trim());
	}

	// 7. Get low-stock books (1 to 5 copies)
	public List<Book> getLowStockBooks() {

		return bookDAO.getLowStockBooks();
	}

	// 8. Get out-of-stock books
	public List<Book> getOutOfStockBooks() {

		return bookDAO.getOutOfStockBooks();
	}

	// 9. Update book stock
	@Transactional
	public boolean updateBookStock(int bookId, int stock) {

		if (bookId <= 0) {
			throw new IllegalArgumentException("Invalid book ID");
		}

		if (stock < 0) {
			throw new IllegalArgumentException("Stock quantity cannot be negative");
		}

		int result = bookDAO.updateBookStock(bookId, stock);

		return result > 0;
	}

	// 10. Get low-stock limit
	public int getLowStockLimit() {

		return LOW_STOCK_LIMIT;
	}

	// 11. Validate book details
	private void validateBook(Book book) {

		if (book.getPrice() <= 0) {
			throw new IllegalArgumentException("Book price must be greater than zero");
		}

		if (book.getStock() < 0) {
			throw new IllegalArgumentException("Stock cannot be negative");
		}
	}
}