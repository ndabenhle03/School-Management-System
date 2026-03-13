package com.mycompany.mini.lms.servlet;

import com.mycompany.mini.lms.model.Assignment;
import com.mycompany.mini.lms.model.Submission;
import com.mycompany.mini.lms.service.AssignmentService;
import com.mycompany.mini.lms.service.SubmissionService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

@WebServlet("/download")
public class DownloadServlet extends HttpServlet {

    @Inject
    private AssignmentService assignmentService;

    @Inject
    private SubmissionService submissionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String type = request.getParameter("type");
        String idStr = request.getParameter("id");

        if (type == null || idStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters.");
            return;
        }

        try {
            long id = Long.parseLong(idStr);
            String filePath = null;
            String fileName = null;

            if ("assignment".equals(type)) {
                Assignment assignment = assignmentService.findAssignmentById(id);
                if (assignment != null) {
                    filePath = assignment.getFilePath(); // Absolute path
                    fileName = assignment.getFileName(); // Original name
                }
            } else if ("submission".equals(type)) {
                Submission submission = submissionService.findSubmissionById(id);
                if (submission != null) {
                    filePath = submission.getFilePath();
                    fileName = submission.getFileName();
                }
            }

            if (filePath != null && fileName != null) {
                File downloadFile = new File(filePath);

                if (downloadFile.exists()) {
                    response.setContentType("application/octet-stream");
                    response.setContentLength((int) downloadFile.length());
                    response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

                    try (FileInputStream in = new FileInputStream(downloadFile);
                         OutputStream out = response.getOutputStream()) {

                        byte[] buffer = new byte[4096];
                        int bytesRead;
                        while ((bytesRead = in.read(buffer)) != -1) {
                            out.write(buffer, 0, bytesRead);
                        }
                    }
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found.");
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Record not found.");
            }

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ID format.");
        }
    }
}
