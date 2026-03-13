<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Quiz Levels</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .card.locked {
            opacity: 0.6;
            background: #f8f8f8;
        }
        .card.locked .btn {
            background-color: var(--text-secondary);
            cursor: not-allowed;
            border: none;
        }
    </style>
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
        <a href="quiz" class="back-link">&larr; Back to Subjects</a>
        <div class="page-header">
            <h1>${subject.name} Levels</h1>
            <p>Complete a level with 80% or more to unlock the next one.</p>
        </div>

        <div class="assignments-grid">
            <c:forEach var="level" items="${levels}">
                <c:set var="isLocked" value="${level.levelNumber > unlockedUpTo}"/>
                
                <div classclass="card ${isLocked ? 'locked' : ''}">
                    <div>
                        <div class="card-header">
                            <h3>${level.title}</h3>
                            <c:if test="${isLocked}">
                                <span class="status-badge status-past-due" style="background-color: var(--text-secondary); border-color: var(--text-secondary);">Locked</span>
                            </c:if>
                            <c:if test="${not isLocked and level.levelNumber < unlockedUpTo}">
                                 <span class="status-badge" style="background-color: #d4edda; border-color: #c3e6cb; color: #155724;">Passed</span>
                            </c:if>
                        </div>
                        <p>Level ${level.levelNumber} of the ${subject.name} challenge.</p>
                    </div>
                    <div class="card-footer">
                        <c:choose>
                            <c:when test="${isLocked}">
                                <a href="#" class="btn btn-primary" style="pointer-events: none;">Locked</a>
                            </c:when>
                            <c:otherwise>
                                <a href="quiz-game?levelId=${level.id}" class="btn btn-primary">
                                    ${level.levelNumber < unlockedUpTo ? 'Play Again' : 'Start Level'}
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>