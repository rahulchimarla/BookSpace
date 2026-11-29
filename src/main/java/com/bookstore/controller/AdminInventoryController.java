package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.service.BookService;

@Controller
@RequestMapping("/admin/inventory")
public class AdminInventoryController {

	private final BookService bookService;

	@Autowired
	public AdminInventoryController(BookService bookService) {
		this.bookService = bookService;
	}

	// Display inventory dashboard
	@GetMapping
	public String viewInventory(Model model) {

		model.addAttribute("books", bookService.getAllBooks());

		model.addAttribute("lowStockBooks", bookService.getLowStockBooks());

		model.addAttribute("outOfStockBooks", bookService.getOutOfStockBooks());

		model.addAttribute("lowStockLimit", bookService.getLowStockLimit());

		return "admin-inventory";
	}

	// Update book stock
	@PostMapping("/update-stock")
	public String updateBookStock(@RequestParam("bookId") int bookId, @RequestParam("stock") int stock,
			RedirectAttributes redirectAttributes) {

		try {

			boolean updated = bookService.updateBookStock(bookId, stock);

			if (updated) {

				redirectAttributes.addFlashAttribute("successMessage", "Book stock updated successfully.");

			} else {

				redirectAttributes.addFlashAttribute("errorMessage", "Book not found or stock was not updated.");
			}

		} catch (IllegalArgumentException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/admin/inventory";
	}
}