package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.service.QuizService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "QuizServlet", urlPatterns = {"/quiz"})
public class QuizServlet extends HttpServlet {
    
    @Inject
    private QuizService quizService;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get all subjects and send them to the JSP
        request.setAttribute("subjects", quizService.getAllSubjects());
        request.getRequestDispatcher("/quiz.jsp").forward(request, response);
    }
}