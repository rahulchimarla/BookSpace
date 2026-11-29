package com.bookstore.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.dao.EmptyResultDataAccessException;

import com.bookstore.model.Author;
import com.bookstore.service.AuthorService;

@Controller
@RequestMapping("/authors")
public class AuthorController {

	private final AuthorService authorService;

	@Autowired
	public AuthorController(AuthorService authorService) {
		this.authorService = authorService;
	}

	// 1. Display Add Author Form
	@GetMapping("/add")
	public String showAddAuthorForm(Model model) {

		model.addAttribute("author", new Author());

		return "add-author";
	}

	// 2. Save Author
	@PostMapping("/add")
	public String addAuthor(@ModelAttribute("author") Author author, RedirectAttributes redirectAttributes) {

		try {
			boolean result = authorService.addAuthor(author);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "Author added successfully!");
			}

		} catch (IllegalArgumentException e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
			return "redirect:/authors/add";
		}

		return "redirect:/authors/list";
	}

	// 3. Display All Authors
	@GetMapping("/list")
	public String getAllAuthors(Model model) {

		List<Author> authors = authorService.getAllAuthors();

		model.addAttribute("authors", authors);

		return "author-list";
	}

	// 4. View Author Details
	@GetMapping("/details/{id}")
	public String getAuthorById(@PathVariable("id") int authorId, Model model) {

		try {
			Author author = authorService.getAuthorById(authorId);

			model.addAttribute("author", author);

			return "author-details";

		} catch (EmptyResultDataAccessException | IllegalArgumentException e) {

			model.addAttribute("errorMessage", "Author not found.");

			return "author-not-found";
		}
	}

	// 5. Display Edit Author Form
	@GetMapping("/edit/{id}")
	public String showEditAuthorForm(@PathVariable("id") int authorId, Model model) {

		try {
			Author author = authorService.getAuthorById(authorId);

			model.addAttribute("author", author);

			return "edit-author";

		} catch (EmptyResultDataAccessException | IllegalArgumentException e) {

			model.addAttribute("errorMessage", "Author not found.");

			return "author-not-found";
		}
	}

	// 6. Update Author
	@PostMapping("/update")
	public String updateAuthor(@ModelAttribute("author") Author author, RedirectAttributes redirectAttributes) {

		try {
			boolean result = authorService.updateAuthor(author);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "Author updated successfully!");
			} else {
				redirectAttributes.addFlashAttribute("errorMessage", "Author was not updated.");
			}

		} catch (IllegalArgumentException e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
			return "redirect:/authors/list";
		}

		return "redirect:/authors/list";
	}

	// 7. Delete Author
	@PostMapping("/delete/{id}")
	public String deleteAuthor(@PathVariable("id") int authorId, RedirectAttributes redirectAttributes) {

		try {
			boolean result = authorService.deleteAuthor(authorId);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "Author deleted successfully!");
			} else {
				redirectAttributes.addFlashAttribute("errorMessage", "Author was not deleted.");
			}

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage",
					"Unable to delete author. This author may be linked to existing books.");
		}

		return "redirect:/authors/list";
	}
}