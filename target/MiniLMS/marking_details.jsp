<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<html>
<head>
    <title>Marking Details</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <%-- Navbar --%>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="marking" class="navbar-logo">
                <svg viewBox="0 0 24 24" width="32" height="32" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 2L2 7L12 12L22 7L12 2Z"></path>
                    <path d="M2 17L12 22L22 17"></path>
                    <path d="M2 12L12 17L22 12"></path>
                </svg>
                Lekelela
            </a>
            <ul class="nav-menu">
                <li class="nav-item"><a href="marking" class="nav-link active">Marking Dashboard</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <%-- Calculate pending submissions --%>
        <c:set var="pendingCount" value="0"/>
        <c:forEach var="sub" items="${submissions}"><c:if test="${empty sub.score}"><c:set var="pendingCount" value="${pendingCount + 1}"/></c:if></c:forEach>
    
        <div class="page-header">
            <a href="${pageContext.request.contextPath}/marking" class="back-link">&larr; Back to Marking Queue</a>
            <h1>${fn:escapeXml(assignment.title)}</h1>
            <p>
                <strong>Course:</strong> ${fn:escapeXml(assignment.courseCode)} | 
                <strong>Due:</strong> ${formattedDueDate} |
                <strong>Submissions:</strong> ${fn:length(submissions)} Total (${pendingCount} Pending)
            </p>
        </div>
    
        <c:choose>
            <c:when test="${empty submissions}">
                <div class="no-data-message">
                    <p>No submissions have been received for this assignment yet.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive-wrapper">
                    <table class="styled-table">
                        <thead>
                            <tr>
                                <th>Student</th>
                                <th>ID</th>
                                <th>Submitted On</th>
                                <th>File</th>
                                <th>Status</th>
                                <th>Score</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="sub" items="${submissions}">
                                <tr>
                                    <td>${fn:escapeXml(sub.student.fullName)}</td>
                                    <td>${fn:escapeXml(sub.student.userId)}</td>
                                    <td>${sub.submissionTime.format(dateTimeFormatter)}</td>
                                    <td>
                                        <c:if test="${not empty sub.fileName}">
                                            <a href="${pageContext.request.contextPath}/download?type=submission&id=${sub.id}">
                                                ${fn:escapeXml(sub.fileName)}
                                            </a>
                                        </c:if>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty sub.score}"><span class="status-badge status-marked">Marked</span></c:when>
                                            <c:otherwise><span class="status-badge status-pending">Pending</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty sub.score}"><span class="score-cell"><fmt:formatNumber value="${sub.score}" maxFractionDigits="1"/>%</span></c:when>
                                            <c:otherwise><span class="score-pending">-</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/grade-submission?id=${sub.id}" class="btn btn-secondary">
                                            ${not empty sub.score ? 'View/Edit Mark' : 'Grade'}
                                        </a>
                                    </td>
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