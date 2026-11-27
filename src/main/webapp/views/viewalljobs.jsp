<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JobPortal | All Jobs</title>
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

<main class="page-shell">
    <div class="content-title">
        <span class="eyebrow">Career opportunities</span>
        <h1 class="mt-3">Explore available jobs</h1>
        <p>Find your next opportunity and put your skills to work.</p>
    </div>
    <div class="row g-4">
        <c:forEach var="jobPost" items="${jobPosts}">
            <div class="col-lg-6">
                <article class="job-card">
                    <div class="card-body">
                        <span class="eyebrow">Open position</span>
                        <h2 class="card-title mt-3">${jobPost.postProfile}</h2>
                        <p class="job-description">${jobPost.postDesc}</p>
                        <div class="mb-3">
                            <span class="meta-label">Experience required</span><br>
                            <span class="experience-pill">${jobPost.reqExperience} years</span>
                        </div>
                        <div>
                            <span class="meta-label">Tech stack</span><br>
                            <c:forEach var="tech" items="${jobPost.postTechStack}">
                                <span class="tech-pill">${tech}</span>
                            </c:forEach>
                        </div>
                    </div>
                    <div class="card-footer d-flex justify-content-between align-items-center">
                        <small class="text-secondary">Build your next chapter</small>
                        <a href="viewalljobs" class="btn btn-sm btn-outline-primary">Explore</a>
                    </div>
                </article>
            </div>
        </c:forEach>
    </div>
</main>
<footer class="footer">© 2026 JobPortal. Built to connect talent with opportunity.</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>

</body>
</html>