package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.User;
import com.mycompany.mini.lms.service.SubmissionService;
import com.mycompany.mini.lms.service.QuizService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/profile"})
public class ProfileServlet extends HttpServlet {

    @Inject
    private SubmissionService submissionService;

    @Inject
    private QuizService quizService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        // Get assignment submissions
        request.setAttribute("submissions",
                submissionService.findSubmissionsForStudent(user.getUserId()));

        // ✅ FIXED: Use long instead of int to avoid NumberFormatException
        request.setAttribute("quizAttempts",
                quizService.getAttemptsForStudent(Long.parseLong(user.getUserId())));

        // Forward to profile.jsp
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
}
