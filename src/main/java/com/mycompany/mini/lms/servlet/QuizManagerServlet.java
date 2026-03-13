package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.service.QuizService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "QuizManagerServlet", urlPatterns = {"/quiz-manager"})
public class QuizManagerServlet extends HttpServlet {
    
    @Inject
    private QuizService quizService;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get data from the service for the dashboard
        request.setAttribute("subjects", quizService.getAllSubjects());
        request.setAttribute("allAttempts", quizService.getAllAttempts());
        
        request.getRequestDispatcher("/quiz-manager.jsp").forward(request, response);
    }
}