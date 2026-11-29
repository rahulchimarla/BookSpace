package com.bookstore.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bookstore.dao.DashboardDAO;

@Service
public class DashboardService {

	private final DashboardDAO dashboardDAO;

	@Autowired
	public DashboardService(DashboardDAO dashboardDAO) {
		this.dashboardDAO = dashboardDAO;
	}

	// Get Total Books
	public long getTotalBooks() {
		return dashboardDAO.getTotalBooks();
	}

	// Get Total Authors
	public long getTotalAuthors() {
		return dashboardDAO.getTotalAuthors();
	}

	// Get Total Categories
	public long getTotalCategories() {
		return dashboardDAO.getTotalCategories();
	}

	// Get Total Users
	public long getTotalUsers() {
		return dashboardDAO.getTotalUsers();
	}

	// Get Total Orders
	public long getTotalOrders() {
		return dashboardDAO.getTotalOrders();
	}
}