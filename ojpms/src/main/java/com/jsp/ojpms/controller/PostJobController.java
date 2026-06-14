package com.jsp.ojpms.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ojpms.dao.JobDao;
import com.jsp.ojpms.dao.UserDao;
import com.jsp.ojpms.entity.Job;
import com.jsp.ojpms.entity.User;
import com.jsp.ojpms.util.EmailUtil;

@WebServlet(value = "/postjob")
public class PostJobController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String title       = req.getParameter("title");
        String description = req.getParameter("description");
        String location    = req.getParameter("location");
        String salary      = req.getParameter("salary");

        Job job = new Job();
        job.setTitle(title);
        job.setDescription(description);
        job.setLocation(location);
        job.setSalary(Double.parseDouble(salary));

        HttpSession session = req.getSession();
        User recruiter = (User) session.getAttribute("user");
        job.setRecuriter(recruiter);

        JobDao.saveJob(job);

        // Send email to all JOB_SEEKER candidates
        String subject = "New Job Alert: " + title;
        String message = "Hello,\n\n"
                + "A new job has been posted on the Job Portal!\n\n"
                + "Job Title   : " + title + "\n"
                + "Location    : " + location + "\n"
                + "Salary      : " + salary + "\n"
                + "Description : " + description + "\n\n"
                + "Login to the portal to apply now!\n\n"
                + "Regards,\nJob Portal Team";

        List<String> candidateEmails = UserDao.getAllCandidateEmails();
        System.out.println("Total candidates to notify: " + candidateEmails.size());

        for (String email : candidateEmails) {
            try {
                EmailUtil.sendEmail(email, subject, message);
                System.out.println("Email sent to: " + email);
            } catch (Exception e) {
                System.out.println("Failed to send email to: " + email);
                e.printStackTrace();
            }
        }

        resp.sendRedirect("post-job.jsp");
    }
}

