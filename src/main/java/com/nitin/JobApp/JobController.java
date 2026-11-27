package com.nitin.JobApp;

import com.nitin.JobApp.model.JobPost;
import com.nitin.JobApp.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.List;

@Controller
public class JobController {
    @Autowired
    private JobService service;

    @GetMapping({"/", "home"})
    public String home() {
        return "home";
    }

    @GetMapping("addjob")
    public String addJob() {
        return "addjob";
    }

    @PostMapping("handleForm")
    public String handleForm(JobPost jobPost, Model model) {
        String description = jobPost.getPostDesc();
        if (description == null || description.trim().isEmpty()) {
            model.addAttribute("descriptionError", "Job description is required.");
            model.addAttribute("jobPost", jobPost);
            return "addjob";
        }
        if (description.length() > 350) {
            model.addAttribute("descriptionError", "Job description must be 350 characters or fewer.");
            model.addAttribute("jobPost", jobPost);
            return "addjob";
        }

        jobPost.setPostDesc(description.trim());
        service.addJob(jobPost);
        return "success";
    }

    @GetMapping("viewalljobs")
    public String viewjobs(Model m){
        List<JobPost> jobs = service.getAllJobs();
        m.addAttribute("jobPosts", jobs);
        return "viewalljobs";
    }
}