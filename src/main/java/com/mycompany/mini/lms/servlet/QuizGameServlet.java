package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.QuizAttempt;
import com.mycompany.mini.lms.model.User;
import com.mycompany.mini.lms.service.QuizService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet(name = "QuizGameServlet", urlPatterns = {"/quiz-game"})
public class QuizGameServlet extends HttpServlet {
    
    @Inject
    private QuizService quizService;
    
    // --- SHOWS THE QUIZ ---
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int levelId = Integer.parseInt(request.getParameter("levelId"));
            request.setAttribute("level", quizService.getLevel(levelId));
            request.setAttribute("questions", quizService.getQuestionsForLevel(levelId));
            request.getRequestDispatcher("/quiz-game.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect("quiz");
        }
    }
    
    // --- HANDLES THE SUBMISSION ---
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int levelId = Integer.parseInt(request.getParameter("levelId"));
            User user = (User) request.getSession().getAttribute("user");
            
            // Get all parameters that start with "q_"
            Map<String, String[]> answers = request.getParameterMap();
            
            // Let the service calculate the score and save the attempt (FIXED)
            // Convert String ID to int
            QuizAttempt attempt = quizService.submitQuiz(levelId, Integer.parseInt(user.getUserId()), answers);
            
            // Store the result in the session to show on the next page
            request.getSession().setAttribute("lastAttempt", attempt);
            
            // Redirect to a result page
            response.sendRedirect("quiz-result");
            
        } catch (Exception e) {
            request.getSession().setAttribute("error", "Error submitting quiz.");
            response.sendRedirect("quiz");
        }
    }
}