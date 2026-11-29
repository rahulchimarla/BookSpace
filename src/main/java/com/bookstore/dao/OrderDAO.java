package com.bookstore.dao;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.PreparedStatementCreator;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Order;
import com.bookstore.model.OrderItem;

@Repository
public class OrderDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public OrderDAO(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// Save a new order and return generated order ID
	public int saveOrder(Order order) {

		String sql = "INSERT INTO orders " + "(user_id, total_amount, status) " + "VALUES (?, ?, ?)";

		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update((PreparedStatementCreator) connection -> {

			PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

			ps.setInt(1, order.getUserId());
			ps.setBigDecimal(2, order.getTotalAmount());
			ps.setString(3, order.getStatus());

			return ps;
		}, keyHolder);

		Number key = keyHolder.getKey();

		if (key == null) {
			throw new IllegalStateException("Order ID was not generated.");
		}

		return key.intValue();
	}

	// Save an individual order item
	public int saveOrderItem(OrderItem item) {

		String sql = "INSERT INTO order_items " + "(order_id, book_id, quantity, price) " + "VALUES (?, ?, ?, ?)";

		return jdbcTemplate.update(sql, item.getOrderId(), item.getBookId(), item.getQuantity(), item.getPrice());
	}

	// Get order by ID
	public Order getOrderById(int orderId) {

		String sql = "SELECT * FROM orders WHERE order_id = ?";

		return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {

			Order order = new Order();

			order.setOrderId(rs.getInt("order_id"));
			order.setUserId(rs.getInt("user_id"));
			order.setOrderDate(rs.getTimestamp("order_date"));
			order.setTotalAmount(rs.getBigDecimal("total_amount"));
			order.setStatus(rs.getString("status"));

			return order;
		}, orderId);
	}

	// Get all orders
	public List<Order> getAllOrders() {

		String sql = "SELECT * FROM orders ORDER BY order_date DESC";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {

			Order order = new Order();

			order.setOrderId(rs.getInt("order_id"));
			order.setUserId(rs.getInt("user_id"));
			order.setOrderDate(rs.getTimestamp("order_date"));
			order.setTotalAmount(rs.getBigDecimal("total_amount"));
			order.setStatus(rs.getString("status"));

			return order;
		});
	}

	// Get orders belonging to a particular customer
	public List<Order> getOrdersByUserId(int userId) {

		String sql = "SELECT * FROM orders " + "WHERE user_id = ? ORDER BY order_date DESC";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {

			Order order = new Order();

			order.setOrderId(rs.getInt("order_id"));
			order.setUserId(rs.getInt("user_id"));
			order.setOrderDate(rs.getTimestamp("order_date"));
			order.setTotalAmount(rs.getBigDecimal("total_amount"));
			order.setStatus(rs.getString("status"));

			return order;
		}, userId);
	}

	// Get all items belonging to an order
	public List<OrderItem> getOrderItems(int orderId) {

		String sql = "SELECT * FROM order_items WHERE order_id = ?";

		return jdbcTemplate.query(sql, (rs, rowNum) -> {

			OrderItem item = new OrderItem();

			item.setItemId(rs.getInt("item_id"));
			item.setOrderId(rs.getInt("order_id"));
			item.setBookId(rs.getInt("book_id"));
			item.setQuantity(rs.getInt("quantity"));
			item.setPrice(rs.getBigDecimal("price"));

			return item;
		}, orderId);
	}

	// Update order status
	public int updateOrderStatus(int orderId, String status) {

		String sql = "UPDATE orders SET status = ? WHERE order_id = ?";

		return jdbcTemplate.update(sql, status, orderId);
	}
}