<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MiniLMS - Grade Submission</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: #f5f5f5;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .details-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .page-header {
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid #ddd;
        }
        
        .back-link {
            display: inline-block;
            margin-bottom: 1rem;
            color: #007bff;
            text-decoration: none;
            font-weight: 500;
        }
        
        .back-link:hover {
            text-decoration: underline;
        }
        
        .submission-file {
            background: #f8f9fa;
            padding: 1.5rem;
            border-radius: 8px;
            margin-bottom: 2rem;
            border-left: 4px solid #007bff;
        }
        
        .download-link {
            color: #007bff;
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .download-link:hover {
            text-decoration: underline;
        }
        
        .grading-form {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: #333;
        }
        
        .form-group input[type="number"] {
            width: 200px;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        
        .form-group input[type="number"]:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 2px rgba(0,123,255,0.25);
        }
        
        .form-group textarea {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            font-family: inherit;
            resize: vertical;
            transition: border-color 0.3s;
        }
        
        .form-group textarea:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 2px rgba(0,123,255,0.25);
        }
        
        .button {
            background: #007bff;
            color: white;
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            transition: background-color 0.3s;
        }
        
        .button:hover {
            background: #0056b3;
        }
        
        .button-cancel {
            background: #6c757d;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        
        .button-cancel:hover {
            background: #545b62;
        }
        
        .button-group {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }
        
        hr {
            margin: 2rem 0;
            border: none;
            border-top: 1px solid #ddd;
        }
        
        .student-info {
            background: #e7f3ff;
            padding: 1rem;
            border-radius: 6px;
            margin-bottom: 1.5rem;
        }
        
        .student-info p {
            margin: 0.25rem 0;
        }
    </style>
</head>
<body>
    <%-- Lecturer Navigation --%>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="${pageContext.request.contextPath}/marking" class="navbar-logo">
                <svg viewBox="0 0 24 24" width="32" height="32" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 2L2 7L12 12L22 7L12 2Z"></path>
                    <path d="M2 17L12 22L22 17"></path>
                    <path d="M2 12L12 17L22 12"></path>
                </svg>
                MiniLMS
            </a>
            <ul class="nav-menu">
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/marking" class="nav-link">Marking Dashboard</a>
                </li>
                <li class="nav-item">
                    <form action="${pageContext.request.contextPath}/logout" method="post" style="display: inline;">
                        <button type="submit" class="logout-btn">Logout</button>
                    </form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="details-container">
        <div class="page-header" style="text-align: left; padding-top: 0;">
            <a href="${pageContext.request.contextPath}/marking-details?id=${submission.assignment.id}" class="back-link">&larr; Back to Submissions</a>
            <h1>Grade Submission</h1>
        </div>

        <div class="student-info">
            <p><strong>Student:</strong> ${fn:escapeXml(submission.student.fullName)} (${fn:escapeXml(submission.student.userId)})</p>
            <p><strong>Assignment:</strong> ${fn:escapeXml(submission.assignment.title)}</p>
            <p><strong>Course:</strong> ${fn:escapeXml(submission.assignment.courseCode)}</p>
            <p><strong>Submitted:</strong> ${submission.submissionTime}</p>
        </div>

        <div class="submission-file">
            <h3>Submitted File</h3>
            <p>
                <c:choose>
                    <c:when test="${not empty submission.fileName}">
                        <a href="${pageContext.request.contextPath}/download?type=submission&id=${submission.id}" class="download-link">
                            📄 ${fn:escapeXml(submission.fileName)}
                        </a>
                    </c:when>
                    <c:otherwise>
                        <span style="color: #666;">No file submitted</span>
                    </c:otherwise>
                </c:choose>
            </p>
        </div>

        <hr>

        <form action="${pageContext.request.contextPath}/grade-submission" method="post" class="grading-form">
            <input type="hidden" name="submissionId" value="${submission.id}">
            
            <div class="form-group">
                <label for="score">Score (%)</label>
                <input type="number" id="score" name="score" min="0" max="100" step="0.1" 
                       value="${submission.score != null ? submission.score : ''}" 
                       placeholder="Enter score 0-100" required>
            </div>
            
            <div class="form-group">
                <label for="feedback">Feedback (Optional)</label>
                <textarea id="feedback" name="feedback" rows="6" 
                          placeholder="Enter feedback for the student...">${submission.feedback != null ? submission.feedback : ''}</textarea>
            </div>
            
            <div class="button-group">
                <button type="submit" class="button">Save Grade</button>
                <a href="${pageContext.request.contextPath}/marking-details?id=${submission.assignment.id}" class="button button-cancel">Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>