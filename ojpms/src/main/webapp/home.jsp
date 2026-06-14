<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Recruitment Management System</title>

    <link
      href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
      rel="stylesheet"
    />

    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
    />

    <style>
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Poppins", sans-serif;
      }

      body {
        min-height: 100vh;
        overflow-x: hidden;
        background: linear-gradient(-45deg, #0f172a, #1e3a8a, #2563eb, #0ea5e9);
        background-size: 400% 400%;
        animation: gradientBG 12s ease infinite;
      }

      @keyframes gradientBG {
        0% {
          background-position: 0% 50%;
        }
        50% {
          background-position: 100% 50%;
        }
        100% {
          background-position: 0% 50%;
        }
      }

      /* Navbar */

      .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 18px 8%;
        background: rgba(255, 255, 255, 0.08);
        backdrop-filter: blur(10px);
        position: sticky;
        top: 0;
        z-index: 1000;
      }

      .logo {
        color: white;
        font-size: 28px;
        font-weight: 700;
      }

      .logo i {
        color: #38bdf8;
      }

      .nav-links {
        display: flex;
        gap: 25px;
      }

      .nav-links a {
        text-decoration: none;
        color: white;
        font-weight: 500;
        transition: 0.3s;
      }

      .nav-links a:hover {
        color: #38bdf8;
      }

      /* Hero Section */

      .hero {
        min-height: 80vh;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        text-align: center;
        padding: 40px 20px;
        color: white;
      }

      .hero h1 {
        font-size: 3.8rem;
        margin-bottom: 15px;
        animation: slideUp 1s ease;
      }

      .hero p {
        max-width: 800px;
        line-height: 1.8;
        font-size: 18px;
        margin-bottom: 35px;
        animation: slideUp 1.2s ease;
      }

      @keyframes slideUp {
        from {
          opacity: 0;
          transform: translateY(50px);
        }
        to {
          opacity: 1;
          transform: translateY(0);
        }
      }

      .btn {
        display: inline-block;
        text-decoration: none;
        padding: 15px 35px;
        margin: 10px;
        border-radius: 50px;
        color: white;
        font-weight: 600;
        transition: 0.4s;
      }

      .register {
        background: #22c55e;
      }

      .login {
        background: #2563eb;
      }

      .btn:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 25px rgba(0, 0, 0, 0.3);
      }

      /* Stats */

      .stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 25px;
        padding: 40px 8%;
      }

      .stat-card {
        background: rgba(255, 255, 255, 0.12);
        backdrop-filter: blur(10px);
        border-radius: 20px;
        padding: 30px;
        text-align: center;
        color: white;
        transition: 0.4s;
      }

      .stat-card:hover {
        transform: translateY(-8px);
      }

      .stat-card h2 {
        color: #38bdf8;
        font-size: 38px;
      }

      /* Features */

      .features {
        padding: 70px 8%;
      }

      .section-title {
        text-align: center;
        color: white;
        font-size: 2.5rem;
        margin-bottom: 40px;
      }

      .feature-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 25px;
      }

      .feature-card {
        background: white;
        border-radius: 20px;
        padding: 30px;
        text-align: center;
        transition: 0.4s;
      }

      .feature-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.25);
      }

      .feature-card i {
        font-size: 50px;
        color: #2563eb;
        margin-bottom: 20px;
      }

      .feature-card h3 {
        margin-bottom: 10px;
      }

      /* Footer */

      .footer {
        text-align: center;
        padding: 25px;
        color: white;
        background: rgba(255, 255, 255, 0.08);
        margin-top: 50px;
      }

      /* Responsive */

      @media (max-width: 768px) {
        .navbar {
          flex-direction: column;
          gap: 15px;
        }

        .nav-links {
          flex-wrap: wrap;
          justify-content: center;
        }

        .hero h1 {
          font-size: 2.5rem;
        }

        .hero p {
          font-size: 16px;
        }
      }
    </style>
  </head>

  <body>
    <!-- Navbar -->

    <nav class="navbar">
      <div class="logo"><i class="fa-solid fa-users"></i> RMS</div>

      <div class="nav-links">
        <a href="#">Home</a>
        <a href="#">Jobs</a>
        <a href="#">Companies</a>
        <a href="#">Services</a>
        <a href="#">Contact</a>
      </div>
    </nav>

    <!-- Hero Section -->

    <section class="hero">
      <h1>Recruitment Management System12</h1>

      <p>
        A smart platform connecting talented candidates with leading companies.
        Manage recruitment, job postings, applications, interviews and hiring
        processes efficiently from one place.
      </p>

      <div>
        <a href="register.jsp" class="btn register">
          <i class="fa-solid fa-user-plus"></i> Register
        </a>

        <a href="login.jsp" class="btn login">
          <i class="fa-solid fa-right-to-bracket"></i> Login
        </a>
      </div>
    </section>

    <!-- Statistics -->

    <section class="stats">
      <div class="stat-card">
        <h2>10K+</h2>
        <p>Registered Candidates</p>
      </div>

      <div class="stat-card">
        <h2>1500+</h2>
        <p>Companies</p>
      </div>

      <div class="stat-card">
        <h2>5000+</h2>
        <p>Jobs Posted</p>
      </div>

      <div class="stat-card">
        <h2>95%</h2>
        <p>Successful Placements</p>
      </div>
    </section>

    <!-- Features -->

    <section class="features">
      <h2 class="section-title">Our Modules</h2>

      <div class="feature-grid">
        <div class="feature-card">
          <i class="fa-solid fa-user"></i>
          <h3>Candidate Module</h3>
          <p>Create profile, upload resume and apply for jobs.</p>
        </div>

        <div class="feature-card">
          <i class="fa-solid fa-building"></i>
          <h3>Recruiter Module</h3>
          <p>Manage vacancies and hire top talent quickly.</p>
        </div>

        <div class="feature-card">
          <i class="fa-solid fa-briefcase"></i>
          <h3>Job Management</h3>
          <p>Create, update and manage job postings.</p>
        </div>

        <div class="feature-card">
          <i class="fa-solid fa-file-lines"></i>
          <h3>Applications</h3>
          <p>Track candidate applications efficiently.</p>
        </div>

        <div class="feature-card">
          <i class="fa-solid fa-calendar-check"></i>
          <h3>Interview Scheduling</h3>
          <p>Schedule and manage interviews easily.</p>
        </div>

        <div class="feature-card">
          <i class="fa-solid fa-chart-column"></i>
          <h3>Reports & Analytics</h3>
          <p>Generate recruitment reports and statistics.</p>
        </div>
      </div>
    </section>

    <footer class="footer">
      © 2026 Recruitment Management System | JSP • Servlet • Hibernate
    </footer>
  </body>
</html>
