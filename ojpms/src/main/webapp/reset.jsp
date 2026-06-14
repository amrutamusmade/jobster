<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | Reset Password</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/reset.css">

</head>

<body>

<div class="reset-page">

    <div class="reset-card">

        <div class="card-header">

            <h1>Reset Password</h1>

            <p>
                Enter your registered email and new password
            </p>

        </div>

        <form action="reset" method="post">

            <div class="form-group">

                <label>Email Address</label>

                <input type="email"
                       name="email"
                       placeholder="Enter Existing Email Id"
                       required>

            </div>

            <div class="form-group">

                <label>New Password</label>

                <input type="password"
                       name="password"
                       placeholder="Enter New Password"
                       required>

            </div>

            <button type="submit"
                    class="reset-btn">

                Reset Password

            </button>

        </form>

        <p class="message">
            ${msg1}
        </p>

        <div class="login-link">

            <a href="login.jsp">
                Back to Login
            </a>

        </div>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>