<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jobster | My Profile</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/profile.css">

</head>

<body>

<%
    if(session.getAttribute("user")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<jsp:include page="navbar.jsp"/>

<div class="profile-page">

    <div class="profile-card">

        <div class="profile-header">

            <div class="avatar">
                ${user.name.substring(0,1)}
            </div>

            <h1>${user.name}</h1>

            <span class="role-badge">
                ${user.role}
            </span>

        </div>

        <div class="profile-details">

            <div class="detail-box">
                <label>Full Name</label>
                <p>${user.name}</p>
            </div>

            <div class="detail-box">
                <label>Email Address</label>
                <p>${user.email}</p>
            </div>

            <div class="detail-box">
                <label>Role</label>
                <p>${user.role}</p>
            </div>

        </div>

        <form action="editprofile" method="get">

            <input type="hidden"
                   name="userId"
                   value="${user.id}">

            <button type="submit"
                    class="edit-btn">

                Edit Profile

            </button>

        </form>

    </div>

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>