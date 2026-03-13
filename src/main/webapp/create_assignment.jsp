<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Create Assignment</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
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
        <div class="page-header">
            <a href="${pageContext.request.contextPath}/marking" class="back-link">&larr; Back to Dashboard</a>
            <h1>Create New Assignment</h1>
            <p>Fill out the details below and upload the instruction file.</p>
        </div>

        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="message-box message-error">${sessionScope.errorMessage}</div>
            <% session.removeAttribute("errorMessage"); %>
        </c:if>

        <div class="card form-card">
            <form action="create-assignment" method="POST" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="title">Assignment Title</label>
                    <input type="text" id="title" name="title" required>
                </div>
                 <div class="form-group">
                     <label for="courseCode">Course Code</label>
                    <input type="text" id="courseCode" name="courseCode" required placeholder="e.g., CS101">
                 </div>
                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="4" required></textarea>
                </div>
                 <div class="form-group">
                    <label for="dueDate">Due Date</label>
                    <input type="date" id="dueDate" name="dueDate" required>
                </div>
                <div class="form-group">
                    <label for="assignmentFile">Instruction File (PDF, DOCX, etc.)</label>
                    <input type="file" id="assignmentFile" name="assignmentFile" required>
                </div>
                <button type="submit" class="btn btn-primary">Create Assignment</button>
            </form>
        </div>
    </div>
</body>
</html>