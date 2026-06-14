<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>

<html>
<head>

<meta charset="UTF-8">

<title>Jobster | Edit Job</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/navbar.css">

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/edit-job.css">

</head>

<body>

<%
if(session.getAttribute("user")==null){
response.sendRedirect("login.jsp");
return;
}
%>

<jsp:include page="navbar.jsp"/>

<div class="edit-page">

```
<div class="edit-card">

    <div class="card-header">
        <h1>Edit Job</h1>
        <p>Update job details and save changes.</p>
    </div>

    <form action="edit-job" method="post">

        <input type="hidden"
               name="jobId"
               value="${job.id}">

        <div class="form-group">
            <label>Job Title</label>

            <input type="text"
                   name="title"
                   value="${job.title}"
                   required>
        </div>

        <div class="form-group">
            <label>Description</label>

            <textarea name="description"
                      required>${job.description}</textarea>
        </div>

        <div class="form-group">
            <label>Location</label>

            <input type="text"
                   name="location"
                   value="${job.location}"
                   required>
        </div>

        <div class="form-group">
            <label>Salary (₹)</label>

            <input type="number"
                   name="salary"
                   value="${job.salary}"
                   step="0.01"
                   required>
        </div>

        <button type="submit"
                class="save-btn">

            Save Changes

        </button>

    </form>

    <a href="recruiter-home"
       class="back-link">

        ← Back to Dashboard

    </a>

</div>
```

</div>

<script src="<%=request.getContextPath()%>/js/theme.js"></script>

</body>
</html>
