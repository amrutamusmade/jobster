<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | Applicants</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/recruiter-applicants.css">

</head>

<body>

<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<jsp:include page="navbar.jsp"/>

<div class="applicants-page">

    <div class="page-header">

        <h1>Applicants</h1>

        <p>Manage applications for your job posting.</p>

    </div>

    <div class="job-summary">

        <h2>${job.title}</h2>

        <span>📍 ${job.location}</span>

    </div>

    <c:choose>

        <c:when test="${empty applications}">

            <div class="empty-card">

                <h3>No Applications Yet</h3>

                <p>No candidates have applied for this position.</p>

            </div>

        </c:when>

        <c:otherwise>

            <div class="applicants-grid">

                <c:forEach var="app" items="${applications}">

                    <div class="applicant-card">

                        <div class="candidate-header">

                            <h3>${app.user.name}</h3>

                            <span class="status-${app.status}">
                                ${app.status}
                            </span>

                        </div>

                        <div class="candidate-info">

                            <p>
                                <strong>Email:</strong>
                                ${app.user.email}
                            </p>

                            <p>
                                <strong>Education:</strong>
                                ${app.education}
                            </p>

                            <p>
                                <strong>Date of Birth:</strong>
                                ${app.dob}
                            </p>

                        </div>

                        <c:if test="${not empty app.resumePath}">

                            <a href="view-resume?file=${app.resumePath}"
                               target="_blank"
                               class="resume-btn">

                                View Resume

                            </a>

                        </c:if>

                        <form action="view-applicants"
                              method="post"
                              class="status-form">

                            <input type="hidden"
                                   name="applicationId"
                                   value="${app.id}">

                            <input type="hidden"
                                   name="jobId"
                                   value="${job.id}">

                            <select name="status">

                                <option value="APPLIED"
                                ${app.status=='APPLIED'?'selected':''}>
                                    APPLIED
                                </option>

                                <option value="SHORTLISTED"
                                ${app.status=='SHORTLISTED'?'selected':''}>
                                    SHORTLISTED
                                </option>

                                <option value="REJECTED"
                                ${app.status=='REJECTED'?'selected':''}>
                                    REJECTED
                                </option>

                                <option value="HIRED"
                                ${app.status=='HIRED'?'selected':''}>
                                    HIRED
                                </option>

                            </select>

                            <button type="submit"
                                    class="update-btn">

                                Update Status

                            </button>

                        </form>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

    <div class="back-section">

        <a href="recruiter-home"
           class="back-link">

            ← Back to Dashboard

        </a>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>