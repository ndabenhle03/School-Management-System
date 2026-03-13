<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<html>
<head>
    <title>Quiz Result - Lekelela</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .result-container { max-width: 600px; margin: 3rem auto; text-align: center; }
        .score-display { font-size: 5rem; font-weight: bold; margin: 1rem 0; }
        .pass { color: #10B981; }
        .fail { color: #EF4444; }
        .action-group { display: flex; gap: 1rem; justify-content: center; margin-top: 2rem; }
    </style>
</head>
<body>
    <div class="container result-container">
        <c:set var="attempt" value="${sessionScope.lastAttempt}"/>
        <c:set var="isPass" value="${attempt.score >= 80}"/>

        <div class="card">
            <h1>${attempt.level.title}</h1>
            <div class="score-display ${isPass ? 'pass' : 'fail'}">
                ${attempt.score}%
            </div>
            
            <p>You answered ${attempt.score / 100 * attempt.totalQuestions} out of ${attempt.totalQuestions} correctly.</p>

            <c:choose>
                <c:when test="${isPass}">
                    <div class="message-box message-success">
                        <strong>Great Job!</strong> You have mastered this topic and unlocked the next level.
                    </div>
                    <div class="action-group">
                        <a href="quiz-levels?subjectId=${attempt.level.subjectId}" class="btn btn-primary">Move to Next Level</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="message-box message-error">
                        <strong>Try Again!</strong> You need at least 80% to progress to the next level.
                    </div>
                    <div class="action-group">
                        <a href="quiz-game?levelId=${attempt.level.id}" class="btn btn-primary" style="background-color: var(--color-orange);">Retry This Level</a>
                        <a href="quiz-levels?subjectId=${attempt.level.subjectId}" class="btn btn-secondary">Back to Topics</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    <% session.removeAttribute("lastAttempt"); %>
</body>
</html>