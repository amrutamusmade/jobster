<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Jobster | Apply Job</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/apply-form.css">

</head>

<body>

<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<jsp:include page="navbar.jsp"/>

<div class="apply-page">

    <div class="apply-card">

        <div class="card-header">
            <h1>Apply for Job</h1>
            <p>Complete your application and upload your resume.</p>
        </div>

        <div class="job-info">
            <div>
                <span>Position</span>
                <h3>${job.title}</h3>
            </div>

            <div>
                <span>Location</span>
                <h3>${job.location}</h3>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="error-box">
                ${error}
            </div>
        </c:if>

        <form action="applyjob"
              method="post"
              enctype="multipart/form-data">

            <input type="hidden"
                   name="jobId"
                   value="${job.id}">

            <div class="form-group">
                <label>Highest Education</label>

                <select name="education" required>
                    <option value="">Select Education</option>
                    <option value="10th">10th</option>
                    <option value="12th">12th</option>
                    <option value="Diploma">Diploma</option>
                    <option value="B.E/B.Tech">B.E / B.Tech</option>
                    <option value="M.E/M.Tech">M.E / M.Tech</option>
                    <option value="BCA">BCA</option>
                    <option value="MCA">MCA</option>
                    <option value="BBA">BBA</option>
                    <option value="MBA">MBA</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label>Date of Birth</label>

                <input type="date"
                       name="dob"
                       required>
            </div>

            <div class="form-group">
                <label>Upload Resume (PDF Only)</label>

                <input type="file"
                       name="resume"
                       accept=".pdf"
                       required>
            </div>

            <button type="submit"
                    class="apply-btn">

                Submit Application

            </button>

        </form>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>