package com.bookstore.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class DashboardDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public DashboardDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// Get Total Books
	public long getTotalBooks() {

		String sql = "SELECT COUNT(*) FROM books";

		return jdbcTemplate.queryForObject(sql, Long.class);
	}

	// Get Total Authors
	public long getTotalAuthors() {

		String sql = "SELECT COUNT(*) FROM authors";

		return jdbcTemplate.queryForObject(sql, Long.class);
	}

	// Get Total Categories
	public long getTotalCategories() {

		String sql = "SELECT COUNT(*) FROM categories";

		return jdbcTemplate.queryForObject(sql, Long.class);
	}

	// Get Total Users
	public long getTotalUsers() {

		String sql = "SELECT COUNT(*) FROM users";

		return jdbcTemplate.queryForObject(sql, Long.class);
	}

	// Get Total Orders
	public long getTotalOrders() {

		String sql = "SELECT COUNT(*) FROM orders";

		return jdbcTemplate.queryForObject(sql, Long.class);
	}
}