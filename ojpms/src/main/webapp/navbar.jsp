<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<nav class="navbar">

    <div class="logo">
        Jobster
    </div>

    <ul class="nav-links">

        <c:if test="${empty user}">

            <c:choose>

                <c:when test="${currentPage == 'home'}">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="login.jsp">Login</a></li>
                    <li><a href="register.jsp">Register</a></li>
                </c:when>

                <c:when test="${currentPage == 'login'}">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="register.jsp">Register</a></li>
                </c:when>

                <c:when test="${currentPage == 'register'}">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="login.jsp">Login</a></li>
                </c:when>

                <c:otherwise>
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="login.jsp">Login</a></li>
                    <li><a href="register.jsp">Register</a></li>
                </c:otherwise>

            </c:choose>

        </c:if>

        <c:if test="${not empty user && user.role == 'JOB_SEEKER'}">

            <li><a href="user-dashboard.jsp">Dashboard</a></li>

            <li><a href="viewjob">Jobs</a></li>

            <li><a href="my-applications">Applications</a></li>

            <li><a href="profile.jsp">Profile</a></li>

            <li><a href="logout">Logout</a></li>

        </c:if>

        <c:if test="${not empty user && user.role == 'RECRUITER'}">

            <li><a href="recruiter-dashboard.jsp">Dashboard</a></li>

            <li><a href="post-job.jsp">Post Job</a></li>

            <li><a href="recruiter-applicants.jsp">Manage Jobs</a></li>

            <li><a href="profile.jsp">Profile</a></li>

            <li><a href="logout">Logout</a></li>

        </c:if>

        <li>
            <button id="themeToggle" class="theme-btn">
                🌙
            </button>
        </li>

    </ul>

</nav>