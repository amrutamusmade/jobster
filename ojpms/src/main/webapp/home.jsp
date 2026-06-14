<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/home.css">

<title>Jobster</title>

</head>
<body>
	  <%
	request.setAttribute("currentPage", "home");
	%>
	
	<%@ include file="navbar.jsp" %>


    <!-- HERO SECTION -->
    <section class="hero">

        <div class="hero-content">

            <h1>Find Your Dream Job Today</h1>

            <p>
                Connect with top companies and discover thousands of opportunities across every industry.
            </p>

            <div class="hero-buttons">
                <a href="login.jsp" class="btn btn-primary">Login</a>
                <a href="register.jsp" class="btn btn-secondary">Register</a>
            </div>

            <!-- JOB CATEGORIES -->
            <div class="categories">

                <div class="category">
                    <i class="fas fa-laptop-code"></i>
                    IT
                </div>

                <div class="category">
                    <i class="fas fa-chart-line"></i>
                    Marketing
                </div>

                <div class="category">
                    <i class="fas fa-user-nurse"></i>
                    Healthcare
                </div>

                <div class="category">
                    <i class="fas fa-briefcase"></i>
                    Finance
                </div>

                <div class="category">
                    <i class="fas fa-hard-hat"></i>
                    Construction
                </div>

                <div class="category">
                    <i class="fas fa-graduation-cap"></i>
                    Education
                </div>

            </div>

        </div>

    </section>

    <!-- Theme JS -->
   <script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>	