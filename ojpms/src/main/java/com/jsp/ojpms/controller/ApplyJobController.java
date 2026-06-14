package com.jsp.ojpms.controller;

import java.io.File;
import java.io.IOException;

import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.jsp.ojpms.dao.ApplicationDao;
import com.jsp.ojpms.entity.Application;
import com.jsp.ojpms.entity.Job;
import com.jsp.ojpms.entity.User;
import com.jsp.ojpms.util.EmailUtil;
import com.jsp.ojpms.util.JPAUtil;

@WebServlet("/applyjob")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 10 * 1024 * 1024
)
public class ApplyJobController extends HttpServlet {

    // ✅ Fixed upload folder OUTSIDE Tomcat — change this path if needed
    private static final String UPLOAD_DIR = "C:/jobportal_resumes";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        if (session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String jobIdStr = req.getParameter("jobId");
        if (jobIdStr == null) {
            resp.sendRedirect("viewjob");
            return;
        }

        int jobId = Integer.parseInt(jobIdStr);
        EntityManager em = JPAUtil.getEm();
        Job job = em.find(Job.class, jobId);

        req.setAttribute("job", job);
        req.getRequestDispatcher("apply-form.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String jobIdStr = req.getParameter("jobId");
        int id = Integer.parseInt(jobIdStr);

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        EntityManager em = JPAUtil.getEm();
        Job job = em.find(Job.class, id);

        if (ApplicationDao.isAlreadyApplied(user.getId(), job.getId())) {
            req.setAttribute("job", job);
            req.setAttribute("error", "You have already applied for this job.");
            req.getRequestDispatcher("apply-form.jsp").forward(req, resp);
            return;
        }

        String education = req.getParameter("education");
        String dob = req.getParameter("dob");

        // ✅ Save resume to fixed folder outside Tomcat
        String resumeFileName = "";
        Part resumePart = req.getPart("resume");
        if (resumePart != null && resumePart.getSize() > 0) {
            File uploadFolder = new File(UPLOAD_DIR);
            if (!uploadFolder.exists()) uploadFolder.mkdirs();

            resumeFileName = user.getId() + "_" + job.getId() + "_" + resumePart.getSubmittedFileName();
            resumePart.write(UPLOAD_DIR + File.separator + resumeFileName);
            System.out.println("Resume saved at: " + UPLOAD_DIR + File.separator + resumeFileName);
        }

        Application application = new Application();
        application.setJob(job);
        application.setUser(user);
        application.setEducation(education);
        application.setDob(dob);
        application.setResumePath(resumeFileName);

        ApplicationDao.saveApplication(application);

        // Email to candidate
        String subject = "Application Submitted for " + job.getTitle();
        String message = "Hello " + user.getName() + ",\n\nYou have successfully applied for: "
                + job.getTitle() + "\nLocation: " + job.getLocation()
                + "\n\nWe will notify you soon.\n\nBest Regards\nJob Portal Team";
        EmailUtil.sendEmail(user.getEmail(), subject, message);

        // Email to recruiter
        User recruiter = job.getRecuriter();
        String recruiterSubject = "New Application for " + job.getTitle();
        String recruiterMessage = "Hello,\n\nA new candidate has applied.\n\nName: " + user.getName()
                + "\nEmail: " + user.getEmail()
                + "\nEducation: " + education
                + "\nDOB: " + dob
                + "\n\nPlease login to review.\n\nBest Regards\nJob Portal Team";
        EmailUtil.sendEmail(recruiter.getEmail(), recruiterSubject, recruiterMessage);

        resp.sendRedirect("my-applications");
    }
}