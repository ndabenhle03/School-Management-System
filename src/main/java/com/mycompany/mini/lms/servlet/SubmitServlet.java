package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.User;
import com.mycompany.mini.lms.service.AssignmentService;
import com.mycompany.mini.lms.service.SubmissionService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

@WebServlet("/submit")
@MultipartConfig(
    maxFileSize = 1024 * 1024 * 10, // 10MB max file size
    maxRequestSize = 1024 * 1024 * 15 // 15MB max request size
)
public class SubmitServlet extends HttpServlet {
    
    @Inject
    private SubmissionService submissionService;

    @Inject
    private AssignmentService assignmentService;
    
    // Define an absolute folder for uploads, similar to CreateAssignmentServlet
    private static final String UPLOAD_DIR = "C:/MiniLMSUploads/submission_files";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("assignments", assignmentService.findAllAssignments());
        String preselectedId = request.getParameter("assignmentId");
        if (preselectedId != null) {
            request.setAttribute("preselectedId", Long.parseLong(preselectedId));
        }
        request.getRequestDispatcher("/submit.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Long assignmentId = Long.parseLong(request.getParameter("assignmentId"));
            User user = (User) request.getSession().getAttribute("user");
            String studentId = user.getUserId();
            Part filePart = request.getPart("assignmentFile");
            
            if (filePart == null || filePart.getSize() == 0) {
                request.getSession().setAttribute("error", "Please select a file to upload.");
                response.sendRedirect("submit?assignmentId=" + assignmentId);
                return;
            }
            
            String originalFileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            // Sanitize and create a unique filename to prevent conflicts
            String uniqueFileName = System.currentTimeMillis() + "_" + originalFileName.replaceAll("[^a-zA-Z0-9\\.\\-_]", "_");
            
            Path uploadDir = Paths.get(UPLOAD_DIR);
            Files.createDirectories(uploadDir); // Ensure the directory exists
            
            String filePath;
            Path targetPath = uploadDir.resolve(uniqueFileName);
            
            // Save the file using modern NIO methods
            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, targetPath, StandardCopyOption.REPLACE_EXISTING);
                filePath = targetPath.toString(); // Get the full absolute path
            }
            
            // Create the submission record with the original filename for display
            // and the full path for system access.
            submissionService.createSubmission(assignmentId, studentId, originalFileName, filePath);

            request.getSession().setAttribute("message", "Assignment submitted successfully!");
            response.sendRedirect("assignments");
            
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Error submitting assignment: " + e.getMessage());
            response.sendRedirect("submit");
        }
    }
}