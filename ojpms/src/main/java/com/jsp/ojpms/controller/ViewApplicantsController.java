package com.jsp.ojpms.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.dao.ApplicationDao;
import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.entity.Application;
import com.jsp.ojpms.entity.Job;
import com.jsp.ojpms.entity.User;
import com.jsp.ojpms.util.EmailUtil;

@WebServlet("/view-applicants")
public class ViewApplicantsController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int jobId = Integer.parseInt(req.getParameter("jobId"));
        Job job = JobDao.getJobById(jobId);

        if (job == null || job.getRecuriter().getId() != user.getId()) {
            resp.sendRedirect("recruiter-home");
            return;
        }

        List<Application> applications = ApplicationDao.getApplicationsByJob(jobId);

        req.setAttribute("job", job);
        req.setAttribute("applications", applications);
        req.getRequestDispatcher("recruiter-applicants.jsp").forward(req, resp);
    }

//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        HttpSession session = req.getSession();
//        User user = (User) session.getAttribute("user");
//
//        if (user == null) {
//            resp.sendRedirect("login.jsp");
//            return;
//        }
//
//        int applicationId = Integer.parseInt(req.getParameter("applicationId"));
//        int jobId = Integer.parseInt(req.getParameter("jobId"));
//        String status = req.getParameter("status");
//
//        ApplicationDao.updateStatus(applicationId, status);
//
//        resp.sendRedirect("view-applicants?jobId=" + jobId);
//    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int applicationId = Integer.parseInt(req.getParameter("applicationId"));
        int jobId = Integer.parseInt(req.getParameter("jobId"));
        String status = req.getParameter("status");

        Application updatedApp = ApplicationDao.updateStatus(applicationId, status);

        // ✅ NEW: Send email to candidate about status update
        if (updatedApp != null && updatedApp.getUser() != null && updatedApp.getJob() != null) {
            String candidateEmail = updatedApp.getUser().getEmail();
            String candidateName = updatedApp.getUser().getName();
            String jobTitle = updatedApp.getJob().getTitle();

            String subject = "Application Status Update - " + jobTitle;
            String message = "Hello " + candidateName + ",\n\n"
                    + "Your application status for the job \"" + jobTitle + "\" has been updated.\n\n"
                    + "New Status: " + status + "\n\n"
                    + "Login to the portal to view more details.\n\n"
                    + "Best Regards,\nJob Portal Team";

            try {
                EmailUtil.sendEmail(candidateEmail, subject, message);
                System.out.println("Status update email sent to: " + candidateEmail);
            } catch (Exception e) {
                System.out.println("Failed to send status update email to: " + candidateEmail);
                e.printStackTrace();
            }
        }

        resp.sendRedirect("view-applicants?jobId=" + jobId);
    }
}