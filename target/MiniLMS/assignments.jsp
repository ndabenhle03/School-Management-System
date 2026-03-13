<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.temporal.ChronoUnit" %>
<html>
<head>
    <title>Assignments</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <% pageContext.setAttribute("today", LocalDate.now());
%>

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
                <li class="nav-item"><a href="quiz" class="nav-link">Quiz</a></li>
                
                <li class="nav-item"><a href="profile" class="nav-link">Profile</a></li>
                <li class="nav-item">
                    <form action="logout" method="post"><button type="submit" class="logout-btn">Logout</button></form>
                </li>
            </ul>
      
  </div>
    </nav>

    <div class="container">
        <div class="page-header">
            <h1>Course Assignments</h1>
            <p>Your central hub for all upcoming and past-due tasks.</p>
        </div>

        <c:if test="${not empty sessionScope.message}">
            <div class="message-box message-success">${sessionScope.message}</div>
            <% session.removeAttribute("message");
%>
        </c:if>

        <c:choose>
            <c:when test="${not empty assignments}">
                <div class="assignments-grid">
                    <c:forEach var="assignment" items="${assignments}">
                        <%-- Logic for status badge --%>
 
                       <c:set var="dueDate" value="${assignment.dueDate}"/>
                        <c:set var="daysUntilDue" value="${ChronoUnit.DAYS.between(today, dueDate)}"/>
                        <c:choose>
                        
    <c:when test="${daysUntilDue < 0}"><c:set var="statusClass" value="status-past-due"/><c:set var="statusText" value="Past Due"/></c:when>
                            <c:when test="${daysUntilDue <= 3}"><c:set var="statusClass" value="status-due-soon"/><c:set var="statusText" value="Due Soon"/></c:when>
                            <c:otherwise><c:set var="statusClass" value="status-open"/><c:set var="statusText" value="Open"/></c:otherwise>
                    
    </c:choose>

                        <div class="card">
                            <div>
                                <div class="card-header">
          
                          <h3>${fn:escapeXml(assignment.title)}</h3>
                                    <span class="status-badge ${statusClass}">${statusText}</span>
                                </div>
    
                            <p><strong>${fn:escapeXml(assignment.courseCode)}</strong> |
Due: ${dateFormatter.format(assignment.dueDate)}</p>
                                <p>${fn:escapeXml(assignment.description)}</p>
                            </div>
                            <div class="card-footer">
          
                      <c:if test="${not empty assignment.fileName}">
                                    <a href="download?type=assignment&id=${assignment.id}" class="btn btn-secondary">Download Instructions</a>
                                </c:if>
   
                             <a href="submit?assignmentId=${assignment.id}" class="btn btn-primary">Submit Work</a>
                            </div>
                        </div>
               
     </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-data-message">
                    <p>No assignments have been posted yet.
Check back soon!</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>