package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.service.AssignmentService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter; // Import DateTimeFormatter

@WebServlet(name = "AssignmentServlet", urlPatterns = {"/assignments"})
public class AssignmentServlet extends HttpServlet {

    @Inject
    private AssignmentService assignmentService;

    // Create a single, reusable formatter. It's thread-safe and efficient.
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("MMM dd, yyyy");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set the list of assignments as a request attribute
        request.setAttribute("assignments", assignmentService.findAllAssignments());
        
        // Add the current date to the request to be used in the JSP
        request.setAttribute("today", LocalDate.now()); 
        
        // Add the date formatter to the request
        request.setAttribute("dateFormatter", DATE_FORMATTER);

        // Forward the request to the JSP page for rendering
        request.getRequestDispatcher("/assignments.jsp").forward(request, response);
    }
}