package com.bookstore.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.CategoryDAO;
import com.bookstore.model.Category;

@Service
public class CategoryService {

	private final CategoryDAO categoryDAO;

	@Autowired
	public CategoryService(CategoryDAO categoryDAO) {
		this.categoryDAO = categoryDAO;
	}

	// 1. Add a new category
	@Transactional
	public boolean addCategory(Category category) {

		validateCategory(category);

		int result = categoryDAO.saveCategory(category);

		return result > 0;
	}

	// 2. Get all categories
	public List<Category> getAllCategories() {

		return categoryDAO.getAllCategories();
	}

	// 3. Get category by ID
	public Category getCategoryById(int categoryId) {

		if (categoryId <= 0) {
			throw new IllegalArgumentException("Invalid category ID");
		}

		return categoryDAO.getCategoryById(categoryId);
	}

	// 4. Update category
	@Transactional
	public boolean updateCategory(Category category) {

		if (category == null || category.getCategoryId() <= 0) {
			throw new IllegalArgumentException("Invalid category details");
		}

		validateCategory(category);

		int result = categoryDAO.updateCategory(category);

		return result > 0;
	}

	// 5. Delete category
	@Transactional
	public boolean deleteCategory(int categoryId) {

		if (categoryId <= 0) {
			throw new IllegalArgumentException("Invalid category ID");
		}

		int result = categoryDAO.deleteCategory(categoryId);

		return result > 0;
	}

	// 6. Validate category details
	private void validateCategory(Category category) {

		if (category == null) {
			throw new IllegalArgumentException("Category cannot be empty");
		}

		if (category.getCategoryName() == null || category.getCategoryName().trim().isEmpty()) {

			throw new IllegalArgumentException("Category name cannot be empty");
		}

		if (category.getCategoryName().trim().length() > 150) {

			throw new IllegalArgumentException("Category name cannot exceed 150 characters");
		}
	}
}