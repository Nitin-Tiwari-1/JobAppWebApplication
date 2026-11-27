package com.nitin.JobApp.repo;

import com.nitin.JobApp.model.JobPost;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Repository
public class JobRepo {
    List<JobPost> jobs = new ArrayList<>(Arrays.asList(
            new JobPost(1,"Java Developer","Develop and maintain Java-based web applications using Spring Boot.", 2,Arrays.asList("Java", "Spring Boot", "MySQL", "Hibernate")),
            new JobPost(2,"PHP Laravel Developer","Build REST APIs and web applications using Laravel framework.",3,Arrays.asList("PHP", "Laravel", "MySQL", "REST API")),
            new JobPost(3,"Frontend Developer","Create responsive and interactive user interfaces for web applications.",1,Arrays.asList("HTML", "CSS", "JavaScript", "React")),
            new JobPost(4,"Python Developer","Develop backend applications and automation scripts using Python.",2,Arrays.asList("Python", "Django", "PostgreSQL", "REST API")),
            new JobPost(5,"Full Stack Developer","Work on both frontend and backend development of web applications.",3,Arrays.asList("Java", "Spring Boot", "React", "MySQL"))
    ));

//    public List<JobPost> getAllJobs(JobPost jobPost){
//        return jobs;
//    }
//
    public List<JobPost> getAllJobs() {
        return jobs;
    }

    public void addJobs(JobPost job){
        jobs.add(job);
        System.out.println(jobs);;
    }
}
