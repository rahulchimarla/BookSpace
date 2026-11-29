package com.bookstore.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bookstore.model.User;
import com.bookstore.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/auth")
public class AuthController {

    private final UserService userService;

    @Autowired
    public AuthController(UserService userService) {
        this.userService = userService;
    }

    // Admin Login Page
    @GetMapping("/admin-login")
    public String showAdminLoginPage() {
        return "admin-login";
    }

    // Customer Login Page
    @GetMapping("/customer-login")
    public String showCustomerLoginPage() {
        return "customer-login";
    }

    // Existing Login Page
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    // Process Login
    @PostMapping("/login")
    public String login(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam(value = "expectedRole", required = false) String expectedRole,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        User user = userService.authenticateUser(email, password);

        if (user == null) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Invalid email or password.");

            return getLoginRedirect(expectedRole);
        }

        // Verify the requested login type
        if (expectedRole != null && !expectedRole.equals(user.getRole())) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "You are not authorized to use this login page.");

            return getLoginRedirect(expectedRole);
        }

        // Create session
        HttpSession session = request.getSession(true);

        // Prevent session fixation
        request.changeSessionId();

        // Store user information
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("userName", user.getName());
        session.setAttribute("userEmail", user.getEmail());
        session.setAttribute("userRole", user.getRole());

        // Redirect based on role
        if ("ADMIN".equals(user.getRole())) {
            return "redirect:/admin/dashboard";
        }

        return "redirect:/books/list";
    }

    // Select login page after failed authentication
    private String getLoginRedirect(String expectedRole) {

        if ("ADMIN".equals(expectedRole)) {
            return "redirect:/auth/admin-login";
        }

        if ("USER".equals(expectedRole)) {
            return "redirect:/auth/customer-login";
        }

        return "redirect:/auth/login";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate();
        }

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "You have logged out successfully.");

        return "redirect:/home";
    }
    // Access Denied Page
    @GetMapping("/access-denied")
    public String showAccessDeniedPage() {
        return "access-denied";
    }
}