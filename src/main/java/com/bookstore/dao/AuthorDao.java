package com.bookstore.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Author;

@Repository
public class AuthorDao {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public AuthorDao(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// 1. Add a new author
	public int saveAuthor(Author author) {

		String sql = "INSERT INTO authors " + "(author_name, biography) " + "VALUES (?, ?)";

		return jdbcTemplate.update(sql, author.getAuthorName(), author.getBiography());
	}

	// 2. Display all authors
	public List<Author> getAllAuthors() {

		String sql = "SELECT * FROM authors";

		return jdbcTemplate.query(sql, authorRowMapper());
	}

	// 3. Get author by ID
	public Author getAuthorById(int authorId) {

		String sql = "SELECT * FROM authors " + "WHERE author_id = ?";

		return jdbcTemplate.queryForObject(sql, authorRowMapper(), authorId);
	}

	// 4. Update author
	public int updateAuthor(Author author) {

		String sql = "UPDATE authors SET " + "author_name = ?, " + "biography = ? " + "WHERE author_id = ?";

		return jdbcTemplate.update(sql, author.getAuthorName(), author.getBiography(), author.getAuthorId());
	}

	// 5. Delete author
	public int deleteAuthor(int authorId) {

		String sql = "DELETE FROM authors " + "WHERE author_id = ?";

		return jdbcTemplate.update(sql, authorId);
	}

	// 6. Common RowMapper
	private RowMapper<Author> authorRowMapper() {

		return (rs, rowNum) -> {

			Author author = new Author();

			author.setAuthorId(rs.getInt("author_id"));
			author.setAuthorName(rs.getString("author_name"));
			author.setBiography(rs.getString("biography"));

			return author;
		};
	}
}