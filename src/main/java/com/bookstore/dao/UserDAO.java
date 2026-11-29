package com.bookstore.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.bookstore.model.User;

@Repository
public class UserDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public UserDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// Add User
	public int saveUser(User user) {

		String sql = "INSERT INTO users " + "(name, email, password_hash, phone, role) " + "VALUES (?, ?, ?, ?, ?)";

		return jdbcTemplate.update(sql, user.getName(), user.getEmail(), user.getPasswordHash(), user.getPhone(),
				user.getRole());
	}

	// Get All Users
	public List<User> getAllUsers() {

		String sql = "SELECT * FROM users ORDER BY user_id DESC";

		return jdbcTemplate.query(sql, userRowMapper());
	}

	// Get User By ID
	public User getUserById(int userId) {

		String sql = "SELECT * FROM users WHERE user_id = ?";

		return jdbcTemplate.queryForObject(sql, userRowMapper(), userId);
	}

	// Get User By Email
	public User getUserByEmail(String email) {

		String sql = "SELECT * FROM users WHERE email = ?";

		return jdbcTemplate.queryForObject(sql, userRowMapper(), email);
	}

	// Update User
	public int updateUser(User user) {

		String sql = "UPDATE users SET " + "name = ?, email = ?, phone = ?, role = ? " + "WHERE user_id = ?";

		return jdbcTemplate.update(sql, user.getName(), user.getEmail(), user.getPhone(), user.getRole(),
				user.getUserId());
	}

	// Update Password
	public int updatePassword(int userId, String passwordHash) {

		String sql = "UPDATE users SET password_hash = ? " + "WHERE user_id = ?";

		return jdbcTemplate.update(sql, passwordHash, userId);
	}

	// Delete User
	public int deleteUser(int userId) {

		String sql = "DELETE FROM users WHERE user_id = ?";

		return jdbcTemplate.update(sql, userId);
	}

	// Row Mapper
	private RowMapper<User> userRowMapper() {

		return (rs, rowNum) -> {

			User user = new User();

			user.setUserId(rs.getInt("user_id"));
			user.setName(rs.getString("name"));
			user.setEmail(rs.getString("email"));
			user.setPasswordHash(rs.getString("password_hash"));
			user.setPhone(rs.getString("phone"));
			user.setRole(rs.getString("role"));
			user.setCreatedAt(rs.getTimestamp("created_at"));

			return user;
		};
	}
}