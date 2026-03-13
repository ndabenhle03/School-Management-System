package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.*;
import com.mycompany.mini.lms.service.QuizService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "QuizLevelServlet", urlPatterns = {"/quiz-levels"})
public class QuizLevelServlet extends HttpServlet {
    @Inject private QuizService quizService;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int subjectId = Integer.parseInt(request.getParameter("subjectId"));
        User user = (User) request.getSession().getAttribute("user");
        
        List<QuizLevel> levels = quizService.getLevelsForSubject(subjectId);
        List<QuizAttempt> history = quizService.getAttemptsForStudent(Long.parseLong(user.getUserId()));

        // Logic: Level 1 is always open. Level N unlocks if Level N-1 has a score >= 80.
        int unlockedUpTo = 1;
        for (QuizLevel lvl : levels) {
            boolean passed = history.stream()
                .anyMatch(a -> a.getLevel().getId() == lvl.getId() && a.getScore() >= 80);
            if (passed && lvl.getLevelNumber() >= unlockedUpTo) {
                unlockedUpTo = lvl.getLevelNumber() + 1;
            }
        }

        request.setAttribute("subject", quizService.getSubject(subjectId));
        request.setAttribute("levels", levels);
        request.setAttribute("unlockedUpTo", unlockedUpTo);
        request.getRequestDispatcher("/quiz-levels.jsp").forward(request, response);
    }
}