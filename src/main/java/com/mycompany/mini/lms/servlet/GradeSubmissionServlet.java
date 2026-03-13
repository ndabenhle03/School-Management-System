package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.Submission;
import com.mycompany.mini.lms.service.SubmissionService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "GradeSubmissionServlet", urlPatterns = {"/grade-submission"})
public class GradeSubmissionServlet extends HttpServlet {

    private static final Logger logger = Logger.getLogger(GradeSubmissionServlet.class.getName());

    @Inject
    private SubmissionService submissionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String submissionIdStr = request.getParameter("id");
        logger.info("=== GradeSubmissionServlet START ===");
        logger.info("Request URL: " + request.getRequestURL());
        logger.info("Query String: " + request.getQueryString());
        logger.info("Submission ID parameter: " + submissionIdStr);
        logger.info("Context Path: " + request.getContextPath());
        logger.info("Servlet Path: " + request.getServletPath());
        
        // Test if servlet is reachable
        logger.info("Servlet is reachable - doGet method executing");
        
        if (submissionIdStr == null || submissionIdStr.trim().isEmpty()) {
            logger.warning("No submission ID provided - redirecting to marking");
            response.sendRedirect(request.getContextPath() + "/marking");
            return;
        }

        try {
            long submissionId = Long.parseLong(submissionIdStr);
            logger.info("Parsed submission ID: " + submissionId);
            
            logger.info("Calling submissionService.findSubmissionById(" + submissionId + ")");
            Submission submission = submissionService.findSubmissionById(submissionId);
            
            logger.info("Submission result: " + submission);
            
            if (submission != null) {
                logger.info("Submission found - student: " + submission.getStudent().getFullName());
                logger.info("Assignment: " + submission.getAssignment().getTitle());
                logger.info("Assignment ID: " + submission.getAssignment().getId());
                
                request.setAttribute("submission", submission);
                String jspPath = "/WEB-INF/grade_submission.jsp";
                logger.info("Forwarding to: " + jspPath);
                
                request.getRequestDispatcher(jspPath).forward(request, response);
                logger.info("Forward completed successfully");
            } else {
                logger.warning("Submission not found for ID: " + submissionId);
                request.getSession().setAttribute("error", "Submission not found.");
                response.sendRedirect(request.getContextPath() + "/marking");
            }
        } catch (NumberFormatException e) {
            logger.log(Level.WARNING, "Invalid submission ID format: " + submissionIdStr, e);
            request.getSession().setAttribute("error", "Invalid submission ID.");
            response.sendRedirect(request.getContextPath() + "/marking");
        } catch (Exception e) {
            logger.log(Level.SEVERE, "Unexpected error in GradeSubmissionServlet", e);
            request.getSession().setAttribute("error", "Server error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/marking");
        } finally {
            logger.info("=== GradeSubmissionServlet END ===");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String submissionIdStr = request.getParameter("submissionId");
        String scoreStr = request.getParameter("score");
        String feedback = request.getParameter("feedback");
        
        logger.info("=== GradeSubmissionServlet POST START ===");
        logger.info("Submission ID: " + submissionIdStr);
        logger.info("Score: " + scoreStr);
        logger.info("Feedback: " + feedback);
        
        if (submissionIdStr == null || scoreStr == null || submissionIdStr.trim().isEmpty()) {
            logger.warning("Missing parameters in POST request");
            request.getSession().setAttribute("error", "Missing required parameters.");
            response.sendRedirect(request.getContextPath() + "/marking");
            return;
        }

        try {
            long submissionId = Long.parseLong(submissionIdStr);
            double score = Double.parseDouble(scoreStr);
            
            Submission submission = submissionService.findSubmissionById(submissionId);
            if (submission != null) {
                submissionService.updateScoreAndFeedback(submissionId, score, feedback);
                logger.info("Successfully updated score for submission ID: " + submissionId);
                
                request.getSession().setAttribute("message", "Grade saved successfully!");
                response.sendRedirect(request.getContextPath() + "/marking-details?id=" + submission.getAssignment().getId());
            } else {
                logger.warning("Submission not found for ID: " + submissionId);
                request.getSession().setAttribute("error", "Submission not found.");
                response.sendRedirect(request.getContextPath() + "/marking");
            }
        } catch (NumberFormatException e) {
            logger.log(Level.WARNING, "Invalid number format in POST", e);
            request.getSession().setAttribute("error", "Invalid score format.");
            response.sendRedirect(request.getContextPath() + "/marking");
        } catch (Exception e) {
            logger.log(Level.SEVERE, "Error updating grade", e);
            request.getSession().setAttribute("error", "Error saving grade: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/marking");
        } finally {
            logger.info("=== GradeSubmissionServlet POST END ===");
        }
    }
}