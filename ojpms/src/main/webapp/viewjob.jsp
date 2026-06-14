<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Jobster | Available Jobs</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/viewjob.css">

</head>

<body>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!-- Navbar Include -->
<jsp:include page="navbar.jsp" />

<div class="jobs-page">

    <div class="page-header">
        <h1>Explore Opportunities</h1>
        <p>Discover jobs from top recruiters and apply instantly.</p>
    </div>

    <div class="search-section">

        <form action="viewjob" method="get">

            <input
                type="text"
                name="search"
                placeholder="Search jobs by title or location">

            <button type="submit">
                Search
            </button>

        </form>

    </div>

    <div class="job-grid">

        <c:forEach var="job" items="${jobs}">

            <div class="job-card">

                <div class="job-header">

                    <h2>${job.title}</h2>

                    <span class="location">
                        📍 ${job.location}
                    </span>

                </div>

                <div class="job-body">
                    <p>${job.description}</p>
                </div>

                <div class="salary">
                    ₹ ${job.salary}
                </div>

                <a href="applyjob?jobId=${job.id}"
                   class="apply-btn">
                    Apply Now
                </a>

                <c:if test="${appliedJobId == job.id}">
                    <p class="error">
                        ${error}
                    </p>
                </c:if>

            </div>

        </c:forEach>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>