<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | Recruiter Dashboard</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/recruiter-dashboard.css">

</head>

<body>

<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<jsp:include page="navbar.jsp"/>

<div class="dashboard-page">

    <div class="hero-section">

        <h1>Recruiter Dashboard</h1>

        <p>
            Welcome back, ${user.name}
        </p>

        <a href="post-job.jsp"
           class="post-job-btn">

            + Post New Job

        </a>

    </div>

    <div class="section-header">

        <h2>Your Posted Jobs</h2>

    </div>

    <c:choose>

        <c:when test="${empty jobs}">

            <div class="empty-state">

                <h3>No Jobs Posted Yet</h3>

                <p>
                    Start by posting your first job opening.
                </p>

            </div>

        </c:when>

        <c:otherwise>

            <div class="jobs-grid">

                <c:forEach var="job" items="${jobs}">

                    <div class="job-card">

                        <div class="job-header">

                            <h3>${job.title}</h3>

                            <span class="location">
                                📍 ${job.location}
                            </span>

                        </div>

                        <div class="job-body">

                            <p>
                                ${job.description}
                            </p>

                        </div>

                        <div class="salary">

                            ₹ ${job.salary}

                        </div>

                        <div class="actions">

                            <a href="view-applicants?jobId=${job.id}"
                               class="btn-view">

                                View Applicants

                            </a>

                            <a href="edit-job?jobId=${job.id}"
                               class="btn-edit">

                                Edit

                            </a>

                            <a href="delete-job?jobId=${job.id}"
                               class="btn-delete"
                               onclick="return confirm('Are you sure you want to delete this job?');">

                                Delete

                            </a>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>