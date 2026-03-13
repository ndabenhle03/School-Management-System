package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.Assignment;
import com.mycompany.mini.lms.service.AssignmentService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;

@WebServlet("/create-assignment")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,      // 1MB
        maxFileSize = 1024 * 1024 * 20,       // 20MB
        maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class CreateAssignmentServlet extends HttpServlet {

    @Inject
    private AssignmentService assignmentService;

    // Absolute folder for uploads (outside WAR)
    private static final String UPLOAD_DIR = "C:/MiniLMSUploads/assignment_files";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/create_assignment.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // --- Read form parameters ---
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String courseCode = request.getParameter("courseCode");
            LocalDate dueDate = LocalDate.parse(request.getParameter("dueDate"));

            Part filePart = request.getPart("assignmentFile");
            String fileName = null;
            String filePath = null;

            if (filePart != null && filePart.getSize() > 0) {
                // --- Sanitize filename ---
                String originalFileName = Paths.get(filePart.getSubmittedFileName())
                                               .getFileName().toString();
                fileName = System.currentTimeMillis() + "_" +
                           originalFileName.replaceAll("[^a-zA-Z0-9\\.\\-_]", "_");

                // --- Ensure upload directory exists ---
                Path uploadDir = Paths.get(UPLOAD_DIR);
                Files.createDirectories(uploadDir);

                // --- Save file using InputStream + NIO ---
                Path targetPath = uploadDir.resolve(fileName);
                try (InputStream input = filePart.getInputStream()) {
                    Files.copy(input, targetPath, StandardCopyOption.REPLACE_EXISTING);
                    // FIX: Use toString() instead of toAbsolutePath().toString()
                    filePath = targetPath.toString();
                }

                System.out.println("INFO: Assignment file saved to: " + filePath);
            }

            // --- Create Assignment object ---
            Assignment assignment = new Assignment();
            assignment.setTitle(title);
            assignment.setDescription(description);
            assignment.setCourseCode(courseCode);
            assignment.setDueDate(dueDate);
            assignment.setFileName(fileName);
            assignment.setFilePath(filePath);

            assignmentService.createAssignment(assignment);

            // --- Success ---
            request.getSession().setAttribute("message", "New assignment created successfully!");
            response.sendRedirect("marking");

        } catch (ServletException | IOException e) {
            request.getSession().setAttribute("errorMessage",
                    "Failed to create assignment: " + e.getMessage());
            response.sendRedirect("create_assignment.jsp");
        }
    }
}