<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<html>
<head>
    <title>Quiz Game</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .quiz-question {
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid var(--border-color);
        }
        .quiz-question h3 {
            margin-bottom: 1.5rem;
            font-size: 1.5rem;
        }
        .quiz-options {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .quiz-option label {
            display: block;
            padding: 1rem;
            border: 2px solid var(--border-color);
            border-radius: var(--border-radius);
            cursor: pointer;
            transition: var(--transition);
        }
        .quiz-option input[type="radio"] {
            display: none; /* Hide the radio button */
        }
        /* Style for when radio is checked */
        .quiz-option input[type="radio"]:checked + label {
            border-color: var(--color-orange);
            background-color: var(--color-orange-light);
            box-shadow: 0 0 0 3px var(--color-orange-light);
        }
        .quiz-option label:hover {
            border-color: var(--color-orange);
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="assignments" class="navbar-logo">...</a>
            <ul class="nav-menu">...</ul>
        </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>${level.title}</h1>
            <p>Answer all questions to complete the level.</p>
        </div>

        <div class="card form-card">
            <form action="quiz-game" method="POST">
                <input type="hidden" name="levelId" value="${level.id}">
                
                <c:forEach var="question" items="${questions}" varStatus="qStatus">
                    <div class="quiz-question">
                        <h3>Question ${qStatus.count}: ${fn:escapeXml(question.questionText)}</h3>
                        
                        <div class="quiz-options">
                            <c:forEach var="option" items="${question.options}">
                                <div class="quiz-option">
                                    <input type="radio" id="opt_${option.id}" 
                                           name="q_${question.id}" 
                                           value="${option.id}" required>
                                    <label for="opt_${option.id}">${fn:escapeXml(option.optionText)}</label>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>

                <button type="submit" class="btn btn-primary" style="width: 100%;">Submit Answers</button>
            </form>
        </div>
    </div>
</body>
</html>