<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recruiter Dashboard</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; padding: 30px; }
    h1 { color: #1e3a8a; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
    .btn-post { padding: 12px 24px; background: #16a34a; color: white; border-radius: 8px; text-decoration: none; font-weight: bold; }
    .btn-post:hover { background: #15803d; }
    .logout-link { color: #2563eb; text-decoration: none; }
    .job-card { background: white; border-radius: 10px; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .job-card h3 { color: #1e40af; margin-top: 0; }
    .actions a, .actions button { display: inline-block; margin-top: 10px; margin-right: 10px; padding: 8px 16px; border-radius: 8px; text-decoration: none; font-size: 14px; border: none; cursor: pointer; color: white; }
    .btn-view { background: #2563eb; }
    .btn-view:hover { background: #1d4ed8; }
    .btn-edit { background: #f59e0b; }
    .btn-edit:hover { background: #d97706; }
    .btn-delete { background: #dc2626; }
    .btn-delete:hover { background: #b91c1c; }
</style>
</head>
<body>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="top-bar">
    <div>
        <h1>WELCOME TO RECRUITER PAGE</h1>
        <h2>Welcome, ${user.name}</h2>
    </div>
    <div>
        <a href="post-job.jsp" class="btn-post">+ Post New Job</a>
        &nbsp;&nbsp;
        <a href="logout" class="logout-link">LogOut</a>
    </div>
</div>

<h2>Your Posted Jobs</h2>

<c:choose>
    <c:when test="${empty jobs}">
        <p>You have not posted any jobs yet.</p>
    </c:when>
    <c:otherwise>
        <c:forEach var="job" items="${jobs}">
            <div class="job-card">
                <h3>${job.title}</h3>
                <p><strong>Location:</strong> ${job.location}</p>
                <p><strong>Salary:</strong> &#8377;${job.salary}</p>
                <p>${job.description}</p>

                <div class="actions">
                    <a href="view-applicants?jobId=${job.id}" class="btn-view">View Applicants</a>
                    <a href="edit-job?jobId=${job.id}" class="btn-edit">Edit Job</a>
                    <a href="delete-job?jobId=${job.id}" class="btn-delete"
                       onclick="return confirm('Are you sure you want to delete this job?');">Delete Job</a>
                </div>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>

</body>
</html>