package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.User;
import com.mycompany.mini.lms.service.UserService;
import com.mycompany.mini.lms.util.PasswordUtil;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SignupServlet", urlPatterns = {"/signup"})
public class SignupServlet extends HttpServlet {

    @Inject
    private UserService userService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/signup.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("userId");
        String role = request.getParameter("role");
        
        // Check if user already exists
        if (userService.findUserById(userId) != null) {
            request.setAttribute("error", "A user with this ID already exists.");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        // Validate role
        if (!"STUDENT".equals(role) && !"LECTURER".equals(role)) {
            request.setAttribute("error", "Please select a valid role.");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        User newUser = new User();
        newUser.setUserId(userId);
        newUser.setFirstName(request.getParameter("firstName"));
        newUser.setLastName(request.getParameter("lastName"));
        newUser.setCourse(request.getParameter("course"));
        
        // Hash the password before saving
        String plainPassword = request.getParameter("password");
        newUser.setPasswordHash(PasswordUtil.hashPassword(plainPassword));
        
        // Set the selected role
        newUser.setRole(role);
        
        userService.createUser(newUser);

        // Redirect to login page with a success message
        request.getSession().setAttribute("successMessage", "Registration successful! Please sign in.");
        response.sendRedirect("login");
    }
}