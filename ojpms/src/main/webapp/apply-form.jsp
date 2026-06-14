<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apply for Job</title>
<style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; display: flex; justify-content: center; padding: 40px; }
    .form-box { background: white; padding: 35px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); width: 500px; }
    h2 { color: #1e3a8a; margin-bottom: 20px; }
    .job-info { background: #eff6ff; padding: 12px; border-radius: 8px; margin-bottom: 20px; color: #1e40af; }
    label { display: block; margin-top: 15px; font-weight: bold; color: #333; }
    input[type=text], input[type=date], select { width: 100%; padding: 10px; margin-top: 5px; border: 1px solid #ccc; border-radius: 8px; font-size: 14px; }
    input[type=file] { margin-top: 8px; }
    .btn-apply { margin-top: 25px; width: 100%; padding: 12px; background: #2563eb; color: white; border: none; border-radius: 8px; font-size: 16px; cursor: pointer; }
    .btn-apply:hover { background: #1d4ed8; }
    .error { color: red; margin-top: 10px; }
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
    <h2>Apply for Job</h2>

    <div class="job-info">
        <strong>Job:</strong> ${job.title} &nbsp;|&nbsp;
        <strong>Location:</strong> ${job.location}
    </div>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

   

    <form action="applyjob" method="post" enctype="multipart/form-data">
        <input type="hidden" name="jobId" value="${job.id}">

        <label>Highest Education</label>
        <select name="education" required>
            <option value="">-- Select --</option>
            <option value="10th">10th</option>
            <option value="12th">12th</option>
            <option value="Diploma">Diploma</option>
            <option value="B.E/B.Tech">B.E / B.Tech</option>
            <option value="M.E/M.Tech">M.E / M.Tech</option>
            <option value="BCA">BCA</option>
            <option value="MCA">MCA</option>
            <option value="BBA">BBA</option>
            <option value="MBA">MBA</option>
            <option value="Other">Other</option>
        </select>

        <label>Date of Birth</label>
        <input type="date" name="dob" required>

        <label>Upload Resume (PDF only)</label>
        <input type="file" name="resume" accept=".pdf" required>

        <button type="submit" class="btn-apply">Submit Application</button>
    </form>
</div>
</body>
</html>