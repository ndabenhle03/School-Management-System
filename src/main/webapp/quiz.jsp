<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Quiz Subjects</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="assignments" class="navbar-logo">
                <svg viewBox="0 0 24 24" width="32" height="32" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2L2 7L12 12L22 7L12 2Z"></path><path d="M2 17L12 22L22 17"></path><path d="M2 12L12 17L22 12"></path></svg>
                Lekelela
            </a>
            <ul class="nav-menu">
                <li class="nav-item"><a href="assignments" class="nav-link">Assignments</a></li>
                <li class="nav-item"><a href="quiz" class="nav-link active">Quiz</a></li>
                <li class="nav-item"><a href="profile" class="nav-link">Profile</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>Quiz Center</h1>
            <p>Select a subject to start your challenge.</p>
        </div>
        
        <c:if test="${not empty sessionScope.error}">
            <div class="message-box message-error">${sessionScope.error}</div>
            <% session.removeAttribute("error"); %>
        </c:if>

        <div class="assignments-grid">
            <c:choose>
                <c:when test="${not empty subjects}">
                    <c:forEach var="subject" items="${subjects}">
                        <div class="card">
                            <div>
                                <h3>${subject.name}</h3>
                                <p>${subject.description}</p>
                            </div>
                            <div class="card-footer">
                                <a href="quiz-levels?subjectId=${subject.id}" class="btn btn-primary">View Levels</a>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p>No quiz subjects are available right now.</p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>