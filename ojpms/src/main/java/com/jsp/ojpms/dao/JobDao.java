package com.jsp.ojpms.dao;

import com.jsp.ojpms.dao.ApplicationDao;
import com.jsp.ojpms.entity.Job;
import com.jsp.ojpms.entity.User;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import com.jsp.ojpms.util.JPAUtil;

public class JobDao {

    public static void saveJob(Job job) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        em.persist(job);
        em.persist(job.getRecuriter());
        et.commit();
    }

    public static List<Job> getAllJobs() {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Job");
        return query.getResultList();
    }

    public static List<Job> getAllJob(String search) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Job WHERE title LIKE ?1 OR location LIKE ?1");
        query.setParameter(1, "%" + search + "%");
        return query.getResultList();
    }

    // NEW: Get all jobs posted by a specific recruiter
    public static List<Job> getJobsByRecruiter(int recruiterId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Job WHERE recuriter.id=?1");
        query.setParameter(1, recruiterId);
        return query.getResultList();
    }

    // NEW: Find a single job by ID
    public static Job getJobById(int id) {
        EntityManager em = JPAUtil.getEm();
        return em.find(Job.class, id);
    }

    // NEW: Update job description, title, location, salary
    public static void updateJob(int id, String title, String description, String location, double salary) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Job job = em.find(Job.class, id);
        if (job != null) {
            job.setTitle(title);
            job.setDescription(description);
            job.setLocation(location);
            job.setSalary(salary);
            em.merge(job);
        }
        et.commit();
    }

    // NEW: Delete a job by ID
    public static void deleteJob(int id) {
        // Delete dependent applications first to avoid foreign key violation
        ApplicationDao.deleteApplicationsByJob(id);

        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Job job = em.find(Job.class, id);
        if (job != null) {
            em.remove(job);
        }
        et.commit();
    }
}