<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>My Applications</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; padding: 30px; }
    h1 { color: #1e3a8a; }
    .summary { background: #2563eb; color: white; display: inline-block; padding: 15px 30px; border-radius: 10px; margin-bottom: 25px; font-size: 18px; }
    .app-card { background: white; border-radius: 10px; padding: 20px; margin-bottom: 15px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    .app-card h3 { color: #1e40af; }
    .status-APPLIED { color: orange; font-weight: bold; }
    .status-SHORTLISTED { color: green; font-weight: bold; }
    .status-REJECTED { color: red; font-weight: bold; }
    .status-HIRED { color: #7c3aed; font-weight: bold; }
    .back-link { display: inline-block; margin-top: 20px; color: #2563eb; text-decoration: none; }
    .back-link:hover { text-decoration: underline; }

    .btn-withdraw { display: inline-block; margin-top: 10px; padding: 8px 18px; background: #dc2626; color: white; border: none; border-radius: 8px; font-size: 14px; cursor: pointer; text-decoration: none; }
    .btn-withdraw:hover { background: #b91c1c; }

</style>
</head>
<body>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h1>My Applications</h1>

<div class="summary">
    Total Applications: ${totalApplied}
</div>

<c:choose>
    <c:when test="${empty applications}">
        <p>You have not applied for any jobs yet.</p>
    </c:when>
    <c:otherwise>
        <c:forEach var="app" items="${applications}">
            <div class="app-card">
                <h3>${app.job.title}</h3>
                <p><strong>Company Location:</strong> ${app.job.location}</p>
               <p><strong>Salary:</strong> &#8377;${app.job.salary}</p>
                <p><strong>Education Submitted:</strong> ${app.education}</p>
                <p><strong>DOB Submitted:</strong> ${app.dob}</p>
                <p><strong>Status:</strong>
                    <span class="status-${app.status}">${app.status}</span>
                </p>
                <c:if test="${app.status == 'APPLIED'}">
                    <a href="withdraw-application?id=${app.id}" class="btn-withdraw"
                       onclick="return confirm('Are you sure you want to withdraw this application?');">
                       Withdraw Application
                    </a>
                </c:if>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>

<a href="user-dashboard.jsp" class="back-link">← Back to Dashboard</a>

</body>
</html>