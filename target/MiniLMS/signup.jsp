<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Lekelela - Sign Up</title>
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
                <p>Create Your Account</p>
            </div>

            <c:if test="${not empty error}">
                <div class="message-box message-error">${error}</div>
            </c:if>
             <c:if test="${not empty success}">
                <div class="message-box message-success">${success}</div>
            </c:if>

            <form method="POST" action="signup">
                <div class="form-group">
                     <label for="firstName">First Name</label>
                    <input type="text" id="firstName" name="firstName" required>
                </div>
                 <div class="form-group">
                    <label for="lastName">Last Name</label>
                     <input type="text" id="lastName" name="lastName" required>
                </div>
                <div class="form-group">
                    <label for="userId">User ID</label>
                    <input type="text" id="userId" name="userId" required>
                </div>
                 <div class="form-group">
                    <label for="course">Course / Program</label>
                    <input type="text" id="course" name="course" placeholder="e.g., Computer Science">
                </div>
                <div class="form-group">
                    <label for="role">Account Type</label>
                    <select id="role" name="role" required>
                        <option value="" disabled selected>-- Select Role --</option>
                        <option value="STUDENT">Student</option>
                        <option value="LECTURER">Lecturer</option>
                    </select>
                </div>
                <div class="form-group">
                     <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <button type="submit" class="btn btn-primary">Sign Up</button>
            </form>
            <div style="text-align: center; margin-top: 1.5rem;">
                <p>Already have an account? <a href="${pageContext.request.contextPath}/login">Sign In</a></p>
            </div>
        </div>
    </div>
</body>
</html>