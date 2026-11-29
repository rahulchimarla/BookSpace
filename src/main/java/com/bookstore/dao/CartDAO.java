package com.bookstore.dao;

import java.sql.Statement;
import java.util.List;
import java.math.BigDecimal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.bookstore.model.Cart;
import com.bookstore.model.CartItem;

@Repository
public class CartDAO {

    private final JdbcTemplate jdbcTemplate;

    @Autowired
    public CartDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Create Cart
    public int createCart(int userId) {

        String sql = "INSERT INTO carts (user_id) VALUES (?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            var ps = connection.prepareStatement(
                    sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, userId);
            return ps;
        }, keyHolder);

        Number key = keyHolder.getKey();

        if (key == null) {
            throw new IllegalStateException("Unable to create cart");
        }

        return key.intValue();
    }

    // Get Cart By User ID
    public Cart getCartByUserId(int userId) {

        String sql = "SELECT * FROM carts WHERE user_id = ?";

        try {
            return jdbcTemplate.queryForObject(
                    sql, cartRowMapper(), userId);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    // Get Cart By Cart ID
    public Cart getCartById(int cartId) {

        String sql = "SELECT * FROM carts WHERE cart_id = ?";

        return jdbcTemplate.queryForObject(
                sql, cartRowMapper(), cartId);
    }

    // Get Book Stock
    public int getBookStock(int bookId) {

        String sql = "SELECT stock FROM books WHERE book_id = ?";

        Integer stock = jdbcTemplate.queryForObject(
                sql, Integer.class, bookId);

        return stock;
    }

    // Get Existing Book Quantity
    public int getExistingQuantity(int cartId, int bookId) {

        String sql = "SELECT COALESCE(SUM(quantity), 0) "
                + "FROM cart_items WHERE cart_id = ? AND book_id = ?";

        Integer quantity = jdbcTemplate.queryForObject(
                sql, Integer.class, cartId, bookId);

        return quantity == null ? 0 : quantity;
    }

    // Get Book ID From Cart Item
    public Integer getBookIdFromCartItem(
            int cartId, int cartItemId) {

        String sql = "SELECT book_id FROM cart_items "
                + "WHERE cart_id = ? AND cart_item_id = ?";

        try {
            return jdbcTemplate.queryForObject(
                    sql, Integer.class, cartId, cartItemId);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    // Add Book To Cart
    public int addCartItem(int cartId, int bookId, int quantity) {

        String sql = "INSERT INTO cart_items "
                + "(cart_id, book_id, quantity) "
                + "VALUES (?, ?, ?) "
                + "ON DUPLICATE KEY UPDATE "
                + "quantity = quantity + VALUES(quantity)";

        return jdbcTemplate.update(sql, cartId, bookId, quantity);
    }

    // Get All Cart Items
    public List<CartItem> getCartItems(int cartId) {

        String sql = "SELECT "
                + "ci.cart_item_id, "
                + "ci.cart_id, "
                + "ci.book_id, "
                + "b.title AS book_title, "
                + "b.price, "
                + "ci.quantity, "
                + "(b.price * ci.quantity) AS subtotal, "
                + "ci.added_at "
                + "FROM cart_items ci "
                + "JOIN books b ON ci.book_id = b.book_id "
                + "WHERE ci.cart_id = ? "
                + "ORDER BY ci.added_at DESC";

        return jdbcTemplate.query(
                sql, cartItemRowMapper(), cartId);
    }

    // Update Cart Item Quantity
    public int updateCartItemQuantity(
            int cartId, int cartItemId, int quantity) {

        String sql = "UPDATE cart_items "
                + "SET quantity = ? "
                + "WHERE cart_item_id = ? AND cart_id = ?";

        return jdbcTemplate.update(
                sql, quantity, cartItemId, cartId);
    }

    // Remove Item From Cart
    public int removeCartItem(int cartId, int cartItemId) {

        String sql = "DELETE FROM cart_items "
                + "WHERE cart_item_id = ? AND cart_id = ?";

        return jdbcTemplate.update(sql, cartItemId, cartId);
    }

    // Clear Cart
    public int clearCart(int cartId) {

        String sql = "DELETE FROM cart_items WHERE cart_id = ?";

        return jdbcTemplate.update(sql, cartId);
    }

    // Calculate Cart Total
    public BigDecimal getCartTotal(int cartId) {

        String sql = "SELECT COALESCE(SUM(b.price * ci.quantity), 0) "
                + "FROM cart_items ci "
                + "JOIN books b ON ci.book_id = b.book_id "
                + "WHERE ci.cart_id = ?";

        return jdbcTemplate.queryForObject(
                sql, BigDecimal.class, cartId);
    }

    // Cart Row Mapper
    private RowMapper<Cart> cartRowMapper() {

        return (rs, rowNum) -> {

            Cart cart = new Cart();

            cart.setCartId(rs.getInt("cart_id"));
            cart.setUserId(rs.getInt("user_id"));
            cart.setCreatedAt(rs.getTimestamp("created_at"));
            cart.setUpdatedAt(rs.getTimestamp("updated_at"));

            return cart;
        };
    }

    // Cart Item Row Mapper
    private RowMapper<CartItem> cartItemRowMapper() {

        return (rs, rowNum) -> {

            CartItem item = new CartItem();

            item.setCartItemId(rs.getInt("cart_item_id"));
            item.setCartId(rs.getInt("cart_id"));
            item.setBookId(rs.getInt("book_id"));
            item.setBookTitle(rs.getString("book_title"));
            item.setPrice(rs.getBigDecimal("price"));
            item.setQuantity(rs.getInt("quantity"));
            item.setSubtotal(rs.getBigDecimal("subtotal"));
            item.setAddedAt(rs.getTimestamp("added_at"));

            return item;
        };
    }
}