package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.service.AssignmentService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.format.DateTimeFormatter;

@WebServlet(name = "MarkingServlet", urlPatterns = {"/marking"})
public class MarkingServlet extends HttpServlet {
    
    @Inject
    private AssignmentService assignmentService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Get all assignments for lecturer dashboard
        request.setAttribute("assignments", assignmentService.findAllAssignments());

        // Create and pass a reusable date formatter for the JSP
        request.setAttribute("dateFormatter", DateTimeFormatter.ofPattern("MMM dd"));

        // Forward to JSP view
        request.getRequestDispatcher("/marking.jsp").forward(request, response);
    }
}
