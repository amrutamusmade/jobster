<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Dashboard</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; padding: 30px; }
    h1 { color: #1e3a8a; }
    .dash-links a {
        display: inline-block; margin: 10px 10px 0 0;
        padding: 12px 24px; background: #2563eb; color: white;
        border-radius: 8px; text-decoration: none; font-weight: bold;
    }
    .dash-links a:hover { background: #1d4ed8; }
    .dash-links a.green { background: #22c55e; }
    .dash-links a.red { background: #ef4444; }
</style>
</head>
<body>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h1>Welcome, ${user.name}!</h1>
<p>What would you like to do today?</p>

<div class="dash-links">
    <a href="viewjob">Browse Jobs</a>
    <a href="my-applications" class="green">My Applications & Status</a>
    <a href="profile.jsp">My Profile</a>
    <a href="logout" class="red">Logout</a>
</div>

</body>
</html>