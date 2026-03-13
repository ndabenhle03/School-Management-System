<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<html>
<head>
    <title>Lecturer Dashboard</title>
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
                <li class="nav-item"><a href="marking" class="nav-link active">Marking Dashboard</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="page-header page-header-split">
            <div>
                <h1>Lecturer Dashboard</h1>
                <p>Logged in as: ${sessionScope.user.fullName} (ID: ${sessionScope.user.userId})</p>
            </div>
            <%-- This button is still here --%>
            <a href="create-assignment" class="btn btn-primary">Create New Assignment</a>
        </div>

        <c:if test="${not empty sessionScope.message}"><div class="message-box message-success">${sessionScope.message}</div><% session.removeAttribute("message"); %></c:if>
        <c:if test="${not empty sessionScope.error}"><div class="message-box message-error">${sessionScope.error}</div><% session.removeAttribute("error"); %></c:if>
        
        <h2>Management Areas</h2>
        
        <div class="assignments-grid" style="margin-bottom: 2.5rem;">
            
            <!-- NEW Card for Quizzes -->
            <div class="card">
                <div>
                    <h3>Quizzes</h3>
                    <p>Create new quizzes, edit levels, and view student performance.</p>
                </div>
                <div class="card-footer">
                    <a href="quiz-manager" class="btn btn-secondary">Manage Quizzes</a>
                </div>
            </div>
        </div>


        <h2 id="assignments-review">Assignments Needing Review</h2>

        <c:choose>
            <c:when test="${not empty assignments}">
                <div class="assignments-grid">
                    <c:forEach var="assignment" items="${assignments}">
                        <c:set var="pendingCount" value="0"/>
                        <c:if test="${not empty assignment.submissions}">
                            <c:forEach var="sub" items="${assignment.submissions}">
                                <c:if test="${empty sub.score}"><c:set var="pendingCount" value="${pendingCount + 1}"/></c:if>
                            </c:forEach>
                        </c:if>
                        
                        <div class="card">
                            <div>
                                <h3>${assignment.title}</h3>
                                <p><strong>${assignment.courseCode}</strong> • Due: ${assignment.dueDate}</p>
                            </div>
                            <div class="card-footer">
                                <div>
                                    <p style="font-size: 1.5rem; font-weight: 700; margin-bottom: 0; color: var(--color-orange);">${pendingCount}</p>
                                    <p style="margin-bottom: 0;">Pending / ${fn:length(assignment.submissions)} Total</p>
                                </div>
                                <a href="marking-details?id=${assignment.id}" class="btn btn-secondary">
                                    ${pendingCount > 0 ? 'Start Marking' : 'View Submissions'}
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                 <div class="no-data-message">
                    <p>No assignments have been created yet.</p>
                    <a href="create-assignment" class="btn btn-primary">Create Your First Assignment</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
