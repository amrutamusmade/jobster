<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | Post New Job</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/post-job.css">

</head>

<body>

<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<jsp:include page="navbar.jsp"/>

<div class="post-page">

    <div class="post-card">

        <div class="card-header">

            <h1>Post New Job</h1>

            <p>
                Create a new opportunity for talented candidates
            </p>

        </div>

        <form action="postjob" method="post">

            <div class="form-group">

                <label>Job Title</label>

                <input type="text"
                       name="title"
                       placeholder="Enter Job Title"
                       required>

            </div>

            <div class="form-group">

                <label>Job Description</label>

                <textarea
                    name="description"
                    placeholder="Describe the role, responsibilities and requirements"
                    required></textarea>

            </div>

            <div class="form-group">

                <label>Location</label>

                <input type="text"
                       name="location"
                       placeholder="Enter Job Location"
                       required>

            </div>

            <div class="form-group">

                <label>Salary (₹)</label>

                <input type="number"
                       name="salary"
                       placeholder="Enter Salary"
                       required>

            </div>

            <button type="submit"
                    class="post-btn">

                Post Job

            </button>

        </form>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>