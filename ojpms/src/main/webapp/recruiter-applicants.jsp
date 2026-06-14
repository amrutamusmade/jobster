<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Applicants</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; padding: 30px; }
    h1 { color: #1e3a8a; }
    .job-info { background: #2563eb; color: white; display: inline-block; padding: 15px 30px; border-radius: 10px; margin-bottom: 25px; font-size: 18px; }
    .app-card { background: white; border-radius: 10px; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .app-card h3 { color: #1e40af; margin-top: 0; }
    .status-APPLIED { color: orange; font-weight: bold; }
    .status-SHORTLISTED { color: green; font-weight: bold; }
    .status-REJECTED { color: red; font-weight: bold; }
    .status-HIRED { color: #7c3aed; font-weight: bold; }
    .back-link { display: inline-block; margin-top: 20px; color: #2563eb; text-decoration: none; }
    .back-link:hover { text-decoration: underline; }
    select { padding: 8px; border-radius: 8px; border: 1px solid #ccc; font-size: 14px; }
    .btn-update { padding: 8px 16px; background: #2563eb; color: white; border: none; border-radius: 8px; font-size: 14px; cursor: pointer; margin-left: 8px; }
    .btn-update:hover { background: #1d4ed8; }
    .resume-link { display: inline-block; margin-top: 6px; color: #2563eb; }
</style>
</head>
<body>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h1>Applicants</h1>

<div class="job-info">
    <strong>Job:</strong> ${job.title} &nbsp;|&nbsp; <strong>Location:</strong> ${job.location}
</div>

<c:choose>
    <c:when test="${empty applications}">
        <p>No applications received for this job yet.</p>
    </c:when>
    <c:otherwise>
        <c:forEach var="app" items="${applications}">
            <div class="app-card">
                <h3>${app.user.name}</h3>
                <p><strong>Email:</strong> ${app.user.email}</p>
                <p><strong>Education:</strong> ${app.education}</p>
                <p><strong>DOB:</strong> ${app.dob}</p>
                <c:if test="${not empty app.resumePath}">
                    <p><a class="resume-link" href="view-resume?file=${app.resumePath}" target="_blank">View Resume</a></p>
                </c:if>
                <p><strong>Current Status:</strong>
                    <span class="status-${app.status}">${app.status}</span>
                </p>

                <form action="view-applicants" method="post">
                    <input type="hidden" name="applicationId" value="${app.id}">
                    <input type="hidden" name="jobId" value="${job.id}">
                    <select name="status">
                        <option value="APPLIED" ${app.status == 'APPLIED' ? 'selected' : ''}>APPLIED</option>
                        <option value="SHORTLISTED" ${app.status == 'SHORTLISTED' ? 'selected' : ''}>SHORTLISTED</option>
                        <option value="REJECTED" ${app.status == 'REJECTED' ? 'selected' : ''}>REJECTED</option>
                        <option value="HIRED" ${app.status == 'HIRED' ? 'selected' : ''}>HIRED</option>
                    </select>
                    <button type="submit" class="btn-update">Update Status</button>
                </form>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>

<a href="recruiter-home" class="back-link">← Back to Dashboard</a>

</body>
</html>