package com.jsp.ojpms.entity;

import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "applications")
public class Application {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private int id;

    @ManyToOne(cascade = CascadeType.MERGE)
    private Job job;

    @ManyToOne(cascade = CascadeType.MERGE)
    private User user;

    private String status = "APPLIED";

    private String education;
    private String dob;
    private String resumePath;

    public Application() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Job getJob() { return job; }
    public void setJob(Job job) { this.job = job; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getEducation() { return education; }
    public void setEducation(String education) { this.education = education; }

    public String getDob() { return dob; }
    public void setDob(String dob) { this.dob = dob; }

    public String getResumePath() { return resumePath; }
    public void setResumePath(String resumePath) { this.resumePath = resumePath; }
}