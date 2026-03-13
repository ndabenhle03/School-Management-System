package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.Assignment;
import com.mycompany.mini.lms.service.AssignmentService;
import com.mycompany.mini.lms.service.SubmissionService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.format.DateTimeFormatter;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "MarkingDetailsServlet", urlPatterns = {"/marking-details"})
public class MarkingDetailsServlet extends HttpServlet {
    
    private static final Logger logger = Logger.getLogger(MarkingDetailsServlet.class.getName());
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("MMM dd, yyyy");
    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("MMM dd, yyyy 'at' HH:mm");
    
    @Inject
    private AssignmentService assignmentService;
    
    @Inject
    private SubmissionService submissionService;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        logger.info("=== MarkingDetailsServlet START ===");
        logger.info("Request URL: " + request.getRequestURL());
        logger.info("Query String: " + request.getQueryString());
        logger.info("Context Path: " + request.getContextPath());
        
        try {
            String idParam = request.getParameter("id");
            if (idParam == null || idParam.trim().isEmpty()) {
                logger.warning("Missing assignment ID parameter");
                response.sendRedirect(request.getContextPath() + "/marking");
                return;
            }
            
            Long assignmentId = Long.parseLong(idParam);
            logger.info("Loading marking details for assignment ID: " + assignmentId);
            
            Assignment assignment = assignmentService.findAssignmentById(assignmentId);
            
            if (assignment != null) {
                // Format dates for display
                String formattedDueDate = assignment.getDueDate().format(DATE_FORMATTER);
                request.setAttribute("formattedDueDate", formattedDueDate);
                
                request.setAttribute("assignment", assignment);
                request.setAttribute("submissions", submissionService.findSubmissionsForAssignment(assignmentId));
                request.setAttribute("dateFormatter", DATE_FORMATTER);
                request.setAttribute("dateTimeFormatter", DATE_TIME_FORMATTER);
                
                logger.info("Forwarding to marking_details.jsp");
                request.getRequestDispatcher("/marking_details.jsp").forward(request, response);
            } else {
                logger.warning("Assignment not found for ID: " + assignmentId);
                request.getSession().setAttribute("error", "Assignment not found.");
                response.sendRedirect(request.getContextPath() + "/marking");
            }
        } catch (NumberFormatException e) {
            logger.log(Level.WARNING, "Invalid assignment ID parameter", e);
            request.getSession().setAttribute("error", "Invalid assignment ID.");
            response.sendRedirect(request.getContextPath() + "/marking");
        } catch (Exception e) {
            logger.log(Level.SEVERE, "Error loading marking details", e);
            request.getSession().setAttribute("error", "Error loading assignment details: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/marking");
        } finally {
            logger.info("=== MarkingDetailsServlet END ===");
        }
    }
}