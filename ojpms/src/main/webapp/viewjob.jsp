<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>All Jobs</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; padding: 30px; }
    h1 { color: #1e3a8a; }
    .search-bar { margin-bottom: 20px; }
    .search-bar input[type=text] { padding: 8px; width: 300px; border-radius: 6px; border: 1px solid #ccc; }
    .search-bar input[type=submit] { padding: 8px 16px; background: #2563eb; color: white; border: none; border-radius: 6px; cursor: pointer; }
    .job-card { background: white; border-radius: 10px; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .job-card h3 { color: #1e40af; margin-bottom: 8px; }
    .apply-btn { display: inline-block; margin-top: 10px; padding: 8px 20px; background: #22c55e; color: white; border-radius: 6px; text-decoration: none; font-weight: bold; }
    .apply-btn:hover { background: #16a34a; }
    .error { color: red; margin-top: 5px; }
</style>
</head>
<body>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h1>Available Jobs</h1>

<div class="search-bar">
    <form action="viewjob" method="get">
        <input type="text" name="search" placeholder="Search by title or location">
        <input type="submit" value="Search">
    </form>
</div>

<c:forEach var="job" items="${jobs}">
    <div class="job-card">
        <h3>${job.title}</h3>
        <p><strong>Description:</strong> ${job.description}</p>
        <p><strong>Location:</strong> ${job.location}</p>
        <p><strong>Salary:</strong> &#8377;${job.salary}</p>

        <!-- Changed: links to apply form with GET -->
        <a href="applyjob?jobId=${job.id}" class="apply-btn">Apply Now</a>

        <c:if test="${appliedJobId == job.id}">
            <p class="error">${error}</p>
        </c:if>
    </div>
</c:forEach>

</body>
</html>