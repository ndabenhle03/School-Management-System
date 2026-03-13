<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<html>
<head>
    <title>Submit Assignment</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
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
                <li class="nav-item"><a href="assignments" class="nav-link active">Assignments</a></li>
                <li class="nav-item"><a href="profile" class="nav-link">Profile</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>Submit Assignment</h1>
            <p>Upload your work before the deadline. Make sure your file follows the required format.</p>
        </div>

        <div class="card form-card">
            <c:if test="${not empty error}">
                <div class="message-box message-error">${error}</div>
            </c:if>

            <form action="submit" method="POST" enctype="multipart/form-data" autocomplete="off">
                <div class="form-group">
                    <label for="assignmentId">Select Assignment</label>
                    <select id="assignmentId" name="assignmentId" required>
                        <option value="" disabled ${empty preselectedId ? 'selected' : ''}>-- Choose an Assignment --</option>
                        <c:forEach var="assignment" items="${assignments}">
                            <option value="${assignment.id}" ${assignment.id == preselectedId ? 'selected' : ''}>
                                ${fn:escapeXml(assignment.title)} (${fn:escapeXml(assignment.courseCode)})
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="studentId">Student ID</label>
                    <input type="text" id="studentId" name="studentId" value="${sessionScope.user.userId}" readonly>
                </div>

                <div class="form-group">
                    <label for="assignmentFile">Assignment File</label>
                    <div class="file-upload-wrapper">
                        <input type="file" id="assignmentFile" name="assignmentFile" required>
                        <label for="assignmentFile" class="file-upload-label">
                            <span id="fileNameDisplay">Click to choose your file</span>
                        </label>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/>
                    </svg>
                    Upload & Submit
                </button>
            </form>
        </div>
    </div>

    <script>
        document.getElementById('assignmentFile').addEventListener('change', function() {
            const fileInput = this;
            const fileNameDisplay = document.getElementById('fileNameDisplay');
            if (fileInput.files.length > 0) {
                fileNameDisplay.textContent = fileInput.files[0].name;
            } else {
                fileNameDisplay.textContent = 'Click to choose your file';
            }
        });
    </script>
</body>
</html>