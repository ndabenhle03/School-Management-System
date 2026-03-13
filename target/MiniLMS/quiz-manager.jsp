<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<html>
<head>
    <title>Quiz Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="marking" class="navbar-logo">
                <svg viewBox="0 0 24 24" width="32" height="32" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2L2 7L12 12L22 7L12 2Z"></path><path d="M2 17L12 22L22 17"></path><path d="M2 12L12 17L22 12"></path></svg>
                Lekelela
            </a>
            <ul class="nav-menu">
                <li class="nav-item"><a href="marking" class="nav-link">Marking Dashboard</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <a href="${pageContext.request.contextPath}/marking" class="back-link">&larr; Back to Marking Queue</a>
            <h1>Quiz Management</h1>
            <p>Review quiz subjects and student performance.</p>
        </div>

        <h2>Quiz Subjects</h2>
        <div class="assignments-grid">
            <c:forEach var="subject" items="${subjects}">
                <div class="card">
                    <h3>${subject.name}</h3>
                    <p>${subject.description}</p>
                    <div class="card-footer">
                        <a href="#" class="btn btn-secondary" style="opacity: 0.5; cursor: not-allowed;">Edit Subject (Future)</a>
                    </div>
                </div>
            </c:forEach>
        </div>
        
        <h2 style="margin-top: 2.5rem;">Student Attempts</h2>
        <c:choose>
            <c:when test="${empty allAttempts}">
                <div class="no-data-message">
                    <p>No students have attempted any quizzes yet.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive-wrapper">
                    <table class="styled-table">
                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Subject</th>
                                <th>Level</th>
                                <th>Score</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% pageContext.setAttribute("dtf", DateTimeFormatter.ofPattern("MMM dd, yyyy 'at' HH:mm")); %>
                            <c:forEach var="attempt" items="${allAttempts}">
                                <tr>
                                    <td>${attempt.studentId}</td>
                                    <td>${attempt.level.subjectId == 1 ? 'Mathematics' : 'Unknown'}</td>
                                    <td>${attempt.level.title}</td>
                                    <td class="score-cell ${attempt.score >= 80 ? 'score-success' : attempt.score >= 60 ? 'score-warning' : 'score-danger'}">
                                        ${attempt.score}%
                                    </td>
                                    <td>${attempt.completedOn.format(dtf)}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>