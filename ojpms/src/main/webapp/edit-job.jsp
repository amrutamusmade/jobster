<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Job</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; display: flex; justify-content: center; padding: 40px; }
    .form-box { background: white; padding: 35px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); width: 500px; }
    h2 { color: #1e3a8a; margin-bottom: 20px; }
    label { display: block; margin-top: 15px; font-weight: bold; color: #333; }
    input[type=text], input[type=number], textarea {
        width: 100%; padding: 10px; margin-top: 5px;
        border: 1px solid #ccc; border-radius: 8px; font-size: 14px;
    }
    textarea { height: 100px; resize: vertical; }
    .btn-save { margin-top: 25px; width: 100%; padding: 12px; background: #f59e0b; color: white; border: none; border-radius: 8px; font-size: 16px; cursor: pointer; font-weight: bold; }
    .btn-save:hover { background: #d97706; }
    .back-link { display: block; margin-top: 15px; color: #2563eb; text-decoration: none; text-align: center; }
</style>
</head>
<body>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="form-box">
    <h2>Edit Job</h2>

    <form action="edit-job" method="post">
        <input type="hidden" name="jobId" value="${job.id}">

        <label>Job Title</label>
        <input type="text" name="title" value="${job.title}" required>

        <label>Description</label>
        <textarea name="description" required>${job.description}</textarea>

        <label>Location</label>
        <input type="text" name="location" value="${job.location}" required>

        <label>Salary (₹)</label>
        <input type="number" name="salary" value="${job.salary}" step="0.01" required>

        <button type="submit" class="btn-save">Save Changes</button>
    </form>

    <a href="recruiter-home" class="back-link">← Back to Dashboard</a>
</div>

</body>
</html>