package com.bookstore.config;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class AdminInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler) throws Exception {

        HttpSession session = request.getSession(false);

        // Check login status
        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/auth/login");

            return false;
        }

        // Check admin role
        Object role = session.getAttribute("userRole");

        if (role == null || !"ADMIN".equals(role.toString())) {

            response.sendRedirect(
                    request.getContextPath() + "/auth/access-denied");

            return false;
        }

        return true;
    }
}