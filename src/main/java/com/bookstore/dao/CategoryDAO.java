package com.bookstore.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Category;

@Repository
public class CategoryDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public CategoryDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// 1. Add a new category
	public int saveCategory(Category category) {

		String sql = "INSERT INTO categories " + "(category_name, description) " + "VALUES (?, ?)";

		return jdbcTemplate.update(sql, category.getCategoryName(), category.getDescription());
	}

	// 2. Display all categories
	public List<Category> getAllCategories() {

		String sql = "SELECT * FROM categories";

		return jdbcTemplate.query(sql, categoryRowMapper());
	}

	// 3. Get category by ID
	public Category getCategoryById(int categoryId) {

		String sql = "SELECT * FROM categories " + "WHERE category_id = ?";

		return jdbcTemplate.queryForObject(sql, categoryRowMapper(), categoryId);
	}

	// 4. Update category
	public int updateCategory(Category category) {

		String sql = "UPDATE categories SET " + "category_name = ?, " + "description = ? " + "WHERE category_id = ?";

		return jdbcTemplate.update(sql, category.getCategoryName(), category.getDescription(),
				category.getCategoryId());
	}

	// 5. Delete category
	public int deleteCategory(int categoryId) {

		String sql = "DELETE FROM categories " + "WHERE category_id = ?";

		return jdbcTemplate.update(sql, categoryId);
	}

	// 6. Common RowMapper
	private RowMapper<Category> categoryRowMapper() {

		return (rs, rowNum) -> {

			Category category = new Category();

			category.setCategoryId(rs.getInt("category_id"));
			category.setCategoryName(rs.getString("category_name"));
			category.setDescription(rs.getString("description"));

			return category;
		};
	}
}