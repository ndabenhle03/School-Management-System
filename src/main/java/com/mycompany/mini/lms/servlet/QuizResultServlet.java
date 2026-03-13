package com.mycompany.mini.lms.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "QuizResultServlet", urlPatterns = {"/quiz-result"})
public class QuizResultServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if a result exists in the session
        if (request.getSession().getAttribute("lastAttempt") == null) {
            response.sendRedirect("quiz");
            return;
        }
        
        request.getRequestDispatcher("/quiz-result.jsp").forward(request, response);
    }
}