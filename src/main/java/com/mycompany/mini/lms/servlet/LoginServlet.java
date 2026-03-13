package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.User;
import com.mycompany.mini.lms.service.UserService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Inject
    private UserService userService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // If user tries to access login page while already logged in, redirect them
        if (request.getSession(false) != null && request.getSession(false).getAttribute("user") != null) {
            User user = (User) request.getSession().getAttribute("user");
            redirectBasedOnRole(user, response);
            return;
        }
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");

        User user = userService.validateUser(userId, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            redirectBasedOnRole(user, response);
        } else {
            request.setAttribute("error", "Invalid ID or password. Please try again.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
    
    private void redirectBasedOnRole(User user, HttpServletResponse response) throws IOException {
        if ("STUDENT".equals(user.getRole())) {
            response.sendRedirect("assignments");
        } else if ("LECTURER".equals(user.getRole())) {
            response.sendRedirect("marking");
        } else {
            response.sendRedirect("login");
        }
    }
}