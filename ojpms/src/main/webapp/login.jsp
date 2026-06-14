<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Jobster | Login</title>

<%
request.setAttribute("currentPage", "login");
%>


<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/login.css">

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="login-container">

    <div class="login-card">

        <h2>Welcome Back</h2>

        <p class="login-subtitle">
            Login to continue your Jobster journey
        </p>

        <form action="login" method="post">

            <div class="input-group">
                <label>Email</label>
                <input type="email" name="email" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>

            <button type="submit" class="login-btn">
                Login
            </button>

        </form>

        <div class="extra-links">

            <a href="reset.jsp">
                Forgot Password?
            </a>

        </div>

        <p class="success-msg">
            ${msg}
        </p>

        <p class="error-msg">
            ${error}
        </p>

        <p class="register-link">
            Don't have an account?
            <a href="register.jsp">Register</a>
        </p>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>