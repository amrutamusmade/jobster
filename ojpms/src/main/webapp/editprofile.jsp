<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>

<html>
<head>

<meta charset="UTF-8">

<title>Jobster | Edit Profile</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/editprofile.css">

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

```
<div class="profile-card">

    <div class="profile-header">
        <h1>Edit Profile</h1>
        <p>Update your personal information</p>
    </div>

    <form action="edituserprofile" method="post">

        <div class="form-group">
            <label>User ID</label>

            <input type="number"
                   name="id"
                   value="${user.id}"
                   readonly>
        </div>

        <div class="form-group">
            <label>Full Name</label>

            <input type="text"
                   name="name"
                   value="${user.name}"
                   required>
        </div>

        <div class="form-group">
            <label>Email Address</label>

            <input type="email"
                   name="email"
                   value="${user.email}"
                   required>
        </div>

        <div class="form-group">
            <label>Password</label>

            <input type="password"
                   name="password"
                   value="${user.password}"
                   required>
        </div>

        <button type="submit"
                class="update-btn">

            Update Profile

        </button>

    </form>

</div>
```

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>
