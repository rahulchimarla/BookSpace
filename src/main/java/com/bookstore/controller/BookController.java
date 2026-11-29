package com.bookstore.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.Book;
import com.bookstore.model.Review;
import com.bookstore.service.BookService;
import com.bookstore.service.ReviewService;

@Controller
@RequestMapping("/books")
public class BookController {

	private final BookService bookService;
	private final ReviewService reviewService;

	@Autowired
	public BookController(BookService bookService, ReviewService reviewService) {
		this.bookService = bookService;
		this.reviewService = reviewService;
	}

	// 1. Display Add Book Form
	@GetMapping("/add")
	public String showAddBookForm(Model model) {

		model.addAttribute("book", new Book());

		return "add-book";
	}

	// 2. Add New Book
	@PostMapping("/add")
	public String addBook(@ModelAttribute("book") Book book, Model model, RedirectAttributes redirectAttributes) {

		try {

			boolean saved = bookService.addBook(book);

			if (saved) {
				redirectAttributes.addFlashAttribute("successMessage", "Book added successfully!");

				return "redirect:/books/add";
			}

			model.addAttribute("errorMessage", "Unable to add book.");

		} catch (IllegalArgumentException e) {

			model.addAttribute("errorMessage", e.getMessage());

		} catch (Exception e) {

			e.printStackTrace();

			model.addAttribute("errorMessage", "Unable to save book. Check the entered details.");
		}

		return "add-book";
	}

	// 3. Display All Books
	@GetMapping("/list")
	public String showAllBooks(Model model) {

		model.addAttribute("books", bookService.getAllBooks());

		return "book-list";
	}

	// 4. View Book Details with Reviews and Ratings
	@GetMapping("/details/{id}")
	public String viewBookDetails(@PathVariable("id") int id, Model model, RedirectAttributes redirectAttributes) {

		try {

			Book book = bookService.getBookById(id);

			List<Review> reviews = reviewService.getReviewsByBookId(id);

			double averageRating = reviewService.getAverageRating(id);

			int reviewCount = reviewService.getReviewCount(id);

			model.addAttribute("book", book);
			model.addAttribute("reviews", reviews);
			model.addAttribute("averageRating", averageRating);
			model.addAttribute("reviewCount", reviewCount);

			return "book-details";

		} catch (EmptyResultDataAccessException e) {

			model.addAttribute("errorMessage", "Book not found with ID: " + id);

			return "book-not-found";
		}
	}

	// 5. Display Edit Book Form
	@GetMapping("/edit/{id}")
	public String showEditBookForm(@PathVariable("id") int id, Model model) {

		try {

			Book book = bookService.getBookById(id);

			model.addAttribute("book", book);

			return "edit-book";

		} catch (EmptyResultDataAccessException e) {

			model.addAttribute("errorMessage", "Book not found with ID: " + id);

			return "book-not-found";
		}
	}

	// 6. Update Book
	@PostMapping("/update")
	public String updateBook(@ModelAttribute("book") Book book, Model model, RedirectAttributes redirectAttributes) {

		try {

			boolean updated = bookService.updateBook(book);

			if (updated) {

				redirectAttributes.addFlashAttribute("successMessage", "Book updated successfully!");

				return "redirect:/books/list";
			}

			model.addAttribute("errorMessage", "Unable to update book.");

			return "edit-book";

		} catch (IllegalArgumentException e) {

			model.addAttribute("errorMessage", e.getMessage());

			return "edit-book";

		} catch (Exception e) {

			e.printStackTrace();

			model.addAttribute("errorMessage", "Unable to update book. Check the entered details.");

			return "edit-book";
		}
	}

	// 7. Delete Book
	@PostMapping("/delete/{id}")
	public String deleteBook(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {

		try {

			boolean deleted = bookService.deleteBook(id);

			if (deleted) {

				redirectAttributes.addFlashAttribute("successMessage", "Book deleted successfully!");

			} else {

				redirectAttributes.addFlashAttribute("errorMessage", "Book not found or already deleted.");
			}

		} catch (Exception e) {

			e.printStackTrace();

			redirectAttributes.addFlashAttribute("errorMessage",
					"Unable to delete book. It may be referenced by an order.");
		}

		return "redirect:/books/list";
	}

	// 8. Search Books
	@GetMapping("/search")
	public String searchBooks(@RequestParam("keyword") String keyword, Model model) {

		List<Book> books = bookService.searchBooks(keyword);

		model.addAttribute("books", books);
		model.addAttribute("keyword", keyword);

		return "book-list";
	}
}