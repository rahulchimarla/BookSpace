package com.bookstore.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.Category;
import com.bookstore.service.CategoryService;

@Controller
@RequestMapping("/categories")
public class CategoryController {

	private final CategoryService categoryService;

	@Autowired
	public CategoryController(CategoryService categoryService) {
		this.categoryService = categoryService;
	}

	// 1. Display Add Category Form
	@GetMapping("/add")
	public String showAddCategoryForm(Model model) {

		model.addAttribute("category", new Category());

		return "add-category";
	}

	// 2. Save Category
	@PostMapping("/add")
	public String addCategory(@ModelAttribute("category") Category category, RedirectAttributes redirectAttributes) {

		try {
			boolean result = categoryService.addCategory(category);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "Category added successfully!");
			}

		} catch (IllegalArgumentException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());

			return "redirect:/categories/add";
		}

		return "redirect:/categories/list";
	}

	// 3. Display All Categories
	@GetMapping("/list")
	public String getAllCategories(Model model) {

		List<Category> categories = categoryService.getAllCategories();

		model.addAttribute("categories", categories);

		return "category-list";
	}

	// 4. View Category Details
	@GetMapping("/details/{id}")
	public String getCategoryById(@PathVariable("id") int categoryId, Model model) {

		try {
			Category category = categoryService.getCategoryById(categoryId);

			model.addAttribute("category", category);

			return "category-details";

		} catch (EmptyResultDataAccessException | IllegalArgumentException e) {

			model.addAttribute("errorMessage", "Category not found.");

			return "category-not-found";
		}
	}

	// 5. Display Edit Category Form
	@GetMapping("/edit/{id}")
	public String showEditCategoryForm(@PathVariable("id") int categoryId, Model model) {

		try {
			Category category = categoryService.getCategoryById(categoryId);

			model.addAttribute("category", category);

			return "edit-category";

		} catch (EmptyResultDataAccessException | IllegalArgumentException e) {

			model.addAttribute("errorMessage", "Category not found.");

			return "category-not-found";
		}
	}

	// 6. Update Category
	@PostMapping("/update")
	public String updateCategory(@ModelAttribute("category") Category category, RedirectAttributes redirectAttributes) {

		try {
			boolean result = categoryService.updateCategory(category);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "Category updated successfully!");
			} else {
				redirectAttributes.addFlashAttribute("errorMessage", "Category was not updated.");
			}

		} catch (IllegalArgumentException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());

			return "redirect:/categories/list";
		}

		return "redirect:/categories/list";
	}

	// 7. Delete Category
	@PostMapping("/delete/{id}")
	public String deleteCategory(@PathVariable("id") int categoryId, RedirectAttributes redirectAttributes) {

		try {
			boolean result = categoryService.deleteCategory(categoryId);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "Category deleted successfully!");
			} else {
				redirectAttributes.addFlashAttribute("errorMessage", "Category was not deleted.");
			}

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage",
					"Unable to delete category. This category may be linked to existing books.");
		}

		return "redirect:/categories/list";
	}
}