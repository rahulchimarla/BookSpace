package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.bookstore.service.DashboardService;

@Controller
@RequestMapping("/admin")
public class DashboardController {

	private final DashboardService dashboardService;

	@Autowired
	public DashboardController(DashboardService dashboardService) {
		this.dashboardService = dashboardService;
	}

	// Admin Dashboard
	@GetMapping("/dashboard")
	public String showDashboard(Model model) {

		model.addAttribute("totalBooks", dashboardService.getTotalBooks());

		model.addAttribute("totalAuthors", dashboardService.getTotalAuthors());

		model.addAttribute("totalCategories", dashboardService.getTotalCategories());

		model.addAttribute("totalUsers", dashboardService.getTotalUsers());

		model.addAttribute("totalOrders", dashboardService.getTotalOrders());

		return "admin-dashboard";
	}
}