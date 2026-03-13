<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<html>
<head>
    <title>Your Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%-- Calculate Average Score --%>
    <c:set var="totalScore" value="0"/>
    <c:set var="totalAssignments" value="0"/>
    <c:forEach var="sub" items="${submissions}">
        <c:if test="${not empty sub.score}">
            <c:set var="totalScore" value="${totalScore + sub.score}"/>
            <c:set var="totalAssignments" value="${totalAssignments + 1}"/>
        </c:if>
    </c:forEach>
    <c:set var="averagePercentage" value="${totalAssignments > 0 ? (totalScore / totalAssignments) : 0}"/>

    <nav class="navbar">
        <div class="navbar-container">
            <a href="assignments" class="navbar-logo">
                <svg viewBox="0 0 24 24" width="32" height="32" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 2L2 7L12 12L22 7L12 2Z"></path>
                    <path d="M2 17L12 22L22 17"></path>
                    <path d="M2 12L12 17L22 12"></path>
                </svg>
                Lekelela
            </a>
            <ul class="nav-menu">
                <li class="nav-item"><a href="assignments" class="nav-link">Assignments</a></li>
                <li class="nav-item"><a href="quiz" class="nav-link">Quiz</a></li>
                <li class="nav-item"><a href="profile" class="nav-link active">Profile</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>Student Performance</h1>
        </div>
        
         <div class="profile-summary">
            <ul>
                <li><span><strong>Name:</strong></span> <span>${sessionScope.user.fullName}</span></li>
                <li><span><strong>ID:</strong></span> <span>${sessionScope.user.userId}</span></li>
                <li><span><strong>Program:</strong></span> <span>${sessionScope.user.course}</span></li>
                <li style="margin-top: 1rem; padding-top: 1rem; border-top: 1px solid var(--border-color);">
                    <span><strong>Assignment Average:</strong></span>
                    <span class="profile-average">
                        <fmt:formatNumber value="${averagePercentage}" maxFractionDigits="1"/>%
                    </span>
                 </li>
            </ul>
        </div>

        <h2>Submission History</h2>
        <c:choose>
            <c:when test="${empty submissions}">
                <div class="no-data-message">
                    <p>No assignments submitted yet.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive-wrapper">
                    <table class="styled-table">
                         <thead>
                            <tr>
                                <th>Course</th>
                                <th>Assignment</th>
                                <th>Submitted File</th>
                                <th>Submission Date</th>
                                <th>Score</th>
                             </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="sub" items="${submissions}">
                                 <tr>
                                    <td>${sub.assignment.courseCode}</td>
                                    <td>${sub.assignment.title}</td>
                                    <td>
                                        <c:if test="${not empty sub.fileName}">
                                             <a href="download?type=submission&id=${sub.id}">${sub.fileName}</a>
                                        </c:if>
                                    </td>
                                    <td>
                                        <c:set var="formatter" value="<%= DateTimeFormatter.ofPattern("MMM dd, yyyy 'at' HH:mm") %>" />
                                         ${sub.submissionTime.format(formatter)}
                                    </td>
                                    <td class="score-cell ${not empty sub.score ? (sub.score >= 80 ? 'score-success' : sub.score >= 60 ? 'score-warning' : 'score-danger') : 'score-pending'}">
                                        <c:choose>
                                             <c:when test="${not empty sub.score}">
                                                <fmt:formatNumber value="${sub.score}" maxFractionDigits="1"/> / 100.0
                                             </c:when>
                                            <c:otherwise>
                                                <span>Awaiting Marking</span>
                                             </c:otherwise>
                                        </c:choose>
                                 </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                     </table>
                </div>
            </c:otherwise>
        </c:choose>
        
        
        <h2 style="margin-top: 2.5rem;">Quiz History</h2>
        <c:choose>
            <c:when test="${empty quizAttempts}">
                <div class="no-data-message">
                    <p>No quizzes attempted yet.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive-wrapper">
                    <table class="styled-table">
                        <thead>
                            <tr>
                                <th>Subject</th>
                                <th>Level</th>
                                <th>Score</th>
                                <th>Date Completed</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%-- We can create a new formatter for the quiz dates --%>
                            <% pageContext.setAttribute("quizDtf", DateTimeFormatter.ofPattern("MMM dd, yyyy 'at' HH:mm")); %>
                            
                            <c:forEach var="attempt" items="${quizAttempts}">
                                <tr>
                                    <%-- This is simple logic for now, you can make this more robust later --%>
                                    <td>${attempt.level.subjectId == 1 ? 'Mathematics' : 'Unknown'}</td>
                                    
                                    <td>${attempt.level.title}</td>
                                    
                                    <td class="score-cell ${attempt.score >= 80 ? 'score-success' : attempt.score >= 60 ? 'score-warning' : 'score-danger'}">
                                        <fmt:formatNumber value="${attempt.score}" maxFractionDigits="0"/>%
                                    </td>
                                    
                                    <td>${attempt.completedOn.format(quizDtf)}</td>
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