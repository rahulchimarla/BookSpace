package com.bookstore.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.bookstore.dao.UserDAO;
import com.bookstore.model.User;

@Service
public class UserService {

	private final UserDAO userDAO;

	@Autowired
	public UserService(UserDAO userDAO) {
		this.userDAO = userDAO;
	}

	// Add User
	@Transactional
	public boolean addUser(User user) {

		validateUser(user);

		if (user.getPasswordHash() == null || user.getPasswordHash().length() < 8) {
			throw new IllegalArgumentException("Password must contain at least 8 characters");
		}

		if (userDAO.getAllUsers().stream()
				.anyMatch(existing -> existing.getEmail().equalsIgnoreCase(user.getEmail().trim()))) {
			throw new IllegalArgumentException("Email already exists");
		}

		// Hash password before saving
		String hashedPassword = PasswordUtil.hashPassword(user.getPasswordHash());

		user.setPasswordHash(hashedPassword);
		user.setEmail(user.getEmail().trim());

		// Every new registration gets USER role
		user.setRole("USER");

		int result = userDAO.saveUser(user);

		return result > 0;
	}

	// Get All Users
	public List<User> getAllUsers() {
		return userDAO.getAllUsers();
	}

	// Get User By ID
	public User getUserById(int userId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID");
		}

		return userDAO.getUserById(userId);
	}

	// Get User By Email
	public User getUserByEmail(String email) {

		if (email == null || email.trim().isEmpty()) {
			throw new IllegalArgumentException("Email cannot be empty");
		}

		try {
			return userDAO.getUserByEmail(email.trim());
		} catch (EmptyResultDataAccessException e) {
			return null;
		}
	}

	// Verify Login Password
	public boolean verifyUserPassword(String email, String password) {

		User user = getUserByEmail(email);

		if (user == null || password == null) {
			return false;
		}

		return PasswordUtil.verifyPassword(password, user.getPasswordHash());
	}

	// Authenticate User
	public User authenticateUser(String email, String password) {

		if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
			return null;
		}

		User user = getUserByEmail(email);

		if (user == null) {
			return null;
		}

		boolean validPassword = PasswordUtil.verifyPassword(password, user.getPasswordHash());

		if (!validPassword) {
			return null;
		}

		return user;
	}

	// Update User
	@Transactional
	public boolean updateUser(User user) {

		if (user == null || user.getUserId() <= 0) {
			throw new IllegalArgumentException("Invalid user details");
		}

		validateUser(user);

		if (userDAO.getAllUsers().stream()
				.anyMatch(existing -> existing.getEmail().equalsIgnoreCase(user.getEmail().trim())
						&& existing.getUserId() != user.getUserId())) {
			throw new IllegalArgumentException("Email already exists");
		}

		user.setEmail(user.getEmail().trim());

		int result = userDAO.updateUser(user);

		return result > 0;
	}

	// Update Password
	@Transactional
	public boolean updatePassword(int userId, String newPassword) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID");
		}

		if (newPassword == null || newPassword.length() < 8) {
			throw new IllegalArgumentException("Password must contain at least 8 characters");
		}

		String hashedPassword = PasswordUtil.hashPassword(newPassword);

		int result = userDAO.updatePassword(userId, hashedPassword);

		return result > 0;
	}

	// Delete User
	@Transactional
	public boolean deleteUser(int userId) {

		if (userId <= 0) {
			throw new IllegalArgumentException("Invalid user ID");
		}

		int result = userDAO.deleteUser(userId);

		return result > 0;
	}

	// Validation
	private void validateUser(User user) {

		if (user == null) {
			throw new IllegalArgumentException("User cannot be empty");
		}

		if (user.getName() == null || user.getName().trim().isEmpty()) {
			throw new IllegalArgumentException("Name cannot be empty");
		}

		if (user.getName().trim().length() > 100) {
			throw new IllegalArgumentException("Name cannot exceed 100 characters");
		}

		if (user.getEmail() == null || !user.getEmail().trim().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
			throw new IllegalArgumentException("Enter a valid email address");
		}

		if (user.getPhone() != null && !user.getPhone().trim().isEmpty()
				&& !user.getPhone().trim().matches("[0-9]{10,15}")) {
			throw new IllegalArgumentException("Enter a valid phone number");
		}
	}
}