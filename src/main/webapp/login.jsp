<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Lekelela - Welcome</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-form-wrapper">
            <div class="auth-header">
                <h1 class="auth-logo">
                    <svg viewBox="0 0 24 24" width="40" height="40" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 2L2 7L12 12L22 7L12 2Z"></path>
                        <path d="M2 17L12 22L22 17"></path>
                        <path d="M2 12L12 17L22 12"></path>
                    </svg>
                    Lekelela
                </h1>
                <p>Your Portal for Assignments and Marking</p>
            </div>

            <c:if test="${not empty error}">
                <div class="message-box message-error">${error}</div>
            </c:if>

            <c:if test="${not empty sessionScope.successMessage}">
                <div class="message-box message-success">${sessionScope.successMessage}</div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>

            <form method="POST" action="login">
                <div class="form-group">
                    <label for="userId">Student / Staff ID</label>
                    <input type="text" id="userId" name="userId" required placeholder="Enter your ID">
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required placeholder="••••••••">
                </div>
                <button type="submit" class="btn btn-primary">Sign In</button>
            </form>
            
            <div style="text-align: center; margin-top: 1.5rem;">
                <p>Don't have an account? <a href="${pageContext.request.contextPath}/signup">Sign Up</a></p>
            </div>
        </div>
    </div>
</body>
</html>