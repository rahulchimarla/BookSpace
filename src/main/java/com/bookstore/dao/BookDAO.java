package com.bookstore.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Book;

@Repository
public class BookDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public BookDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// 1. Save a new book
	public int saveBook(Book book) {

		String sql = "INSERT INTO books " + "(title, isbn, price, stock, description, author_id, category_id) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";

		return jdbcTemplate.update(sql, book.getTitle(), book.getIsbn(), book.getPrice(), book.getStock(),
				book.getDescription(), book.getAuthorId(), book.getCategoryId());
	}

	// 2. Get all books
	public List<Book> getAllBooks() {

		String sql = "SELECT * FROM books ORDER BY title";

		return jdbcTemplate.query(sql, bookRowMapper());
	}

	// 3. Get book by ID
	public Book getBookById(int bookId) {

		String sql = "SELECT * FROM books WHERE book_id = ?";

		return jdbcTemplate.queryForObject(sql, bookRowMapper(), bookId);
	}

	// 4. Update book
	public int updateBook(Book book) {

		String sql = "UPDATE books SET " + "title = ?, " + "isbn = ?, " + "price = ?, " + "stock = ?, "
				+ "description = ?, " + "author_id = ?, " + "category_id = ? " + "WHERE book_id = ?";

		return jdbcTemplate.update(sql, book.getTitle(), book.getIsbn(), book.getPrice(), book.getStock(),
				book.getDescription(), book.getAuthorId(), book.getCategoryId(), book.getBookId());
	}

	// 5. Delete book
	public int deleteBook(int bookId) {

		String sql = "DELETE FROM books WHERE book_id = ?";

		return jdbcTemplate.update(sql, bookId);
	}

	// 6. Search books by title, ISBN or author name
	public List<Book> searchBooks(String keyword) {

		String sql = "SELECT b.* FROM books b " + "INNER JOIN authors a " + "ON b.author_id = a.author_id "
				+ "WHERE b.title LIKE ? " + "OR b.isbn LIKE ? " + "OR a.author_name LIKE ?";

		String searchKeyword = "%" + keyword.trim() + "%";

		return jdbcTemplate.query(sql, bookRowMapper(), searchKeyword, searchKeyword, searchKeyword);
	}

	// 7. Get low-stock books (1 to 5 copies)
	public List<Book> getLowStockBooks() {

		String sql = "SELECT * FROM books " + "WHERE stock > 0 AND stock <= 5 " + "ORDER BY stock ASC";

		return jdbcTemplate.query(sql, bookRowMapper());
	}

	// 8. Get out-of-stock books
	public List<Book> getOutOfStockBooks() {

		String sql = "SELECT * FROM books " + "WHERE stock = 0 " + "ORDER BY title";

		return jdbcTemplate.query(sql, bookRowMapper());
	}

	// 9. Update book stock
	public int updateBookStock(int bookId, int stock) {

		String sql = "UPDATE books SET stock = ? " + "WHERE book_id = ?";

		return jdbcTemplate.update(sql, stock, bookId);
	}

	// 10. Common RowMapper
	private RowMapper<Book> bookRowMapper() {

		return (rs, rowNum) -> {

			Book book = new Book();

			book.setBookId(rs.getInt("book_id"));
			book.setTitle(rs.getString("title"));
			book.setIsbn(rs.getString("isbn"));
			book.setPrice(rs.getDouble("price"));
			book.setStock(rs.getInt("stock"));
			book.setDescription(rs.getString("description"));
			book.setAuthorId(rs.getInt("author_id"));
			book.setCategoryId(rs.getInt("category_id"));

			return book;
		};
	}
}