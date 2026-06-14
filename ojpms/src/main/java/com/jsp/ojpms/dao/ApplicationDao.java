package com.jsp.ojpms.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;

import com.jsp.ojpms.entity.Application;
import com.jsp.ojpms.util.JPAUtil;

public class ApplicationDao {

    public static void saveApplication(Application application) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        em.merge(application);
        et.commit();
    }

    public static boolean isAlreadyApplied(int uId, int jobId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Application WHERE user.id=?1 AND job.id=?2");
        query.setParameter(1, uId);
        query.setParameter(2, jobId);
        List list = query.getResultList();
        return !list.isEmpty();
    }
    
    public static void deleteApplication(int applicationId, int userId) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Application app = em.find(Application.class, applicationId);
        if (app != null && app.getUser().getId() == userId) {
            em.remove(app);
        }
        et.commit();
    }

    public static List<Application> getApplicationsByUser(int userId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Application WHERE user.id=?1");
        query.setParameter(1, userId);
        return query.getResultList();
    }

    public static List<Application> getApplicationsByJob(int jobId) {
        EntityManager em = JPAUtil.getEm();
        Query query = em.createQuery("FROM Application WHERE job.id=?1");
        query.setParameter(1, jobId);
        return query.getResultList();
    }
    
    public static void deleteApplicationsByJob(int jobId) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Query query = em.createQuery("DELETE FROM Application WHERE job.id=?1");
        query.setParameter(1, jobId);
        query.executeUpdate();
        et.commit();
    }

    
    public static Application updateStatus(int applicationId, String status) {
        EntityManager em = JPAUtil.getEm();
        EntityTransaction et = em.getTransaction();
        et.begin();
        Application app = em.find(Application.class, applicationId);
        if (app != null) {
            app.setStatus(status);
            em.merge(app);
        }
        et.commit();
        return app;
    }
}