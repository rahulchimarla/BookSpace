package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.User;
import com.bookstore.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/users")
public class UserController {

	private final UserService userService;

	@Autowired
	public UserController(UserService userService) {
		this.userService = userService;
	}

	// Open Registration / Add User Page
	@GetMapping("/add")
	public String showAddUserPage(Model model) {
		model.addAttribute("user", new User());
		return "add-user";
	}

	// Register Customer / Add User
	@PostMapping("/add")
	public String addUser(@ModelAttribute("user") User user, HttpSession session,
			RedirectAttributes redirectAttributes) {

		boolean isAdmin = session != null && "ADMIN".equals(session.getAttribute("userRole"));

		try {

			boolean result = userService.addUser(user);

			if (result) {

				redirectAttributes.addFlashAttribute("successMessage", "Account created successfully! Please login.");

				if (isAdmin) {
					redirectAttributes.addFlashAttribute("successMessage", "User added successfully!");

					return "redirect:/users/list";
				}

				return "redirect:/auth/customer-login";

			} else {

				redirectAttributes.addFlashAttribute("errorMessage", "Unable to create account. Please try again.");
			}

		} catch (Exception e) {

			redirectAttributes.addFlashAttribute("errorMessage",
					e.getMessage() != null ? e.getMessage() : "Unable to create account.");
		}

		if (isAdmin) {
			return "redirect:/users/list";
		}

		return "redirect:/users/add";
	}

	// Display All Users
	@GetMapping("/list")
	public String getAllUsers(Model model) {
		model.addAttribute("users", userService.getAllUsers());
		return "user-list";
	}

	// View User Details
	@GetMapping("/details/{id}")
	public String getUserDetails(@PathVariable("id") int userId, Model model) {

		try {
			User user = userService.getUserById(userId);
			model.addAttribute("user", user);
			return "user-details";

		} catch (EmptyResultDataAccessException | IllegalArgumentException e) {
			return "user-not-found";
		}
	}

	// Open Edit User Page
	@GetMapping("/edit/{id}")
	public String showEditUserPage(@PathVariable("id") int userId, Model model) {

		try {
			User user = userService.getUserById(userId);
			model.addAttribute("user", user);
			return "edit-user";

		} catch (EmptyResultDataAccessException | IllegalArgumentException e) {
			return "user-not-found";
		}
	}

	// Update User
	@PostMapping("/update")
	public String updateUser(@ModelAttribute("user") User user, RedirectAttributes redirectAttributes) {

		try {
			boolean result = userService.updateUser(user);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "User updated successfully!");
			} else {
				redirectAttributes.addFlashAttribute("errorMessage", "Unable to update user.");
			}

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/users/list";
	}

	// Delete User
	@PostMapping("/delete/{id}")
	public String deleteUser(@PathVariable("id") int userId, RedirectAttributes redirectAttributes) {

		try {
			boolean result = userService.deleteUser(userId);

			if (result) {
				redirectAttributes.addFlashAttribute("successMessage", "User deleted successfully!");
			} else {
				redirectAttributes.addFlashAttribute("errorMessage", "Unable to delete user.");
			}

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage",
					"Unable to delete user. The user may be linked to existing orders.");
		}

		return "redirect:/users/list";
	}
}