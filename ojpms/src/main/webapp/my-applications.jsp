<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | My Applications</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/my-applications.css">

</head>

<body>

<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<jsp:include page="navbar.jsp"/>

<div class="applications-page">

    <div class="page-header">
        <h1>My Applications</h1>
        <p>Track all your job applications in one place.</p>
    </div>

    <div class="summary-card">
        <h2>${totalApplied}</h2>
        <span>Total Applications</span>
    </div>

    <c:choose>

        <c:when test="${empty applications}">

            <div class="empty-state">
                <h3>No Applications Found</h3>
                <p>You have not applied for any jobs yet.</p>
            </div>

        </c:when>

        <c:otherwise>

            <div class="applications-grid">

                <c:forEach var="app" items="${applications}">

                    <div class="app-card">

                        <div class="card-header">
                            <h2>${app.job.title}</h2>
                            <span class="location">
                                📍 ${app.job.location}
                            </span>
                        </div>

                        <div class="card-body">

                            <p>
                                <strong>Salary:</strong>
                                ₹ ${app.job.salary}
                            </p>

                            <p>
                                <strong>Education:</strong>
                                ${app.education}
                            </p>

                            <p>
                                <strong>Date of Birth:</strong>
                                ${app.dob}
                            </p>

                            <p>
                                <strong>Status:</strong>

                                <span class="status-${app.status}">
                                    ${app.status}
                                </span>
                            </p>

                        </div>

                        <c:if test="${app.status == 'APPLIED'}">

                            <a href="withdraw-application?id=${app.id}"
                               class="withdraw-btn"
                               onclick="return confirm('Are you sure you want to withdraw this application?');">

                                Withdraw Application

                            </a>

                        </c:if>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

    <div class="back-section">
        <a href="user-dashboard.jsp"
           class="back-link">

            ← Back to Dashboard

        </a>
    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>