<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | User Dashboard</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/user-dashboard.css">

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

        <h1>Welcome, ${user.name} 👋</h1>

        <p>
            Find your dream job and track your applications.
        </p>

    </div>

    <div class="dashboard-grid">

        <a href="viewjob" class="dashboard-card browse">

            <div class="card-icon">💼</div>

            <h3>Browse Jobs</h3>

            <p>Explore available opportunities.</p>

        </a>

        <a href="my-applications" class="dashboard-card applications">

            <div class="card-icon">📄</div>

            <h3>My Applications</h3>

            <p>Track status of your applications.</p>

        </a>

        <a href="profile.jsp" class="dashboard-card profile">

            <div class="card-icon">👤</div>

            <h3>My Profile</h3>

            <p>View and update your profile information.</p>

        </a>

        <a href="logout" class="dashboard-card logout">

            <div class="card-icon">🚪</div>

            <h3>Logout</h3>

            <p>Sign out from your account.</p>

        </a>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>