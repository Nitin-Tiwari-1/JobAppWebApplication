<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.nitin.JobApp.model.JobPost" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JobPortal | Job Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="style1.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="home">
            <span class="brand-mark">J</span> JobPortal
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="addjob">Post a Job</a></li>
                <li class="nav-item"><a class="nav-link" href="mailto:contact@example.com">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<%
    JobPost myJobPost = (JobPost) request.getAttribute("jobPost");
%>
<main class="page-shell">
    <div class="content-title">
        <span class="eyebrow">Position overview</span>
        <h1 class="mt-3">Job post details</h1>
        <p>Review the role, experience and technologies required.</p>
    </div>
    <section class="surface-card details-card">
        <span class="eyebrow">Job opportunity</span>
        <h2><%= myJobPost.getPostProfile() %></h2>
        <div class="detail-block">
            <strong>Description</strong>
            <p><%= myJobPost.getPostDesc() %></p>
        </div>
        <div class="detail-block">
            <strong>Experience required</strong>
            <p><span class="experience-pill"><%= myJobPost.getReqExperience() %> years</span></p>
        </div>
        <div class="detail-block">
            <strong>Tech stack</strong>
            <ul class="tech-list">
                <% for (String tech : myJobPost.getPostTechStack()) { %>
                <li><%= tech %></li>
                <% } %>
            </ul>
        </div>
        <div class="pt-4">
            <a href="viewalljobs" class="btn btn-primary">← Back to all jobs</a>
        </div>
    </section>
</main>
<footer class="footer">© 2026 JobPortal. Built to connect talent with opportunity.</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>

</body>
</html>