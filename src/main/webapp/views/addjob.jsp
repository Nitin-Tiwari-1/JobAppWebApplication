<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JobPortal | Post a Job</title>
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
        <span class="eyebrow">For employers</span>
        <h1 class="mt-3">Create a job post</h1>
        <p>Share the details of your opportunity with the right candidates.</p>
    </div>
    <section class="surface-card form-card">
        <form action="handleForm" method="post">
            <div class="row g-3">
                <div class="col-md-6">
                    <label for="postId" class="form-label">Post ID</label>
                    <input type="text" class="form-control" id="postId" name="postId" placeholder="e.g. JOB-101" required>
                </div>
                <div class="col-md-6">
                    <label for="postProfile" class="form-label">Job profile</label>
                    <input type="text" class="form-control" id="postProfile" name="postProfile" placeholder="e.g. Java Developer" required>
                </div>
                <div class="col-12">
                    <label for="postDesc" class="form-label">Job description (350 characters maximum)</label>
                    <textarea class="form-control" id="postDesc" name="postDesc" rows="4"
                              maxlength="350"
                              placeholder="Describe the role, responsibilities and ideal candidate..."
                              required>${jobPost.postDesc}</textarea>
                    <div class="d-flex justify-content-between mt-1">
                        <span class="form-hint">Keep it clear and concise.</span>
                        <span class="form-hint"><span id="descriptionCount">0</span>/350 characters</span>
                    </div>
                    <c:if test="${not empty descriptionError}">
                        <div class="text-danger small mt-1">${descriptionError}</div>
                    </c:if>
                </div>
                <div class="col-md-6">
                    <label for="reqExperience" class="form-label">Required experience (years)</label>
                    <input type="number" min="0" class="form-control" id="reqExperience" name="reqExperience"
                           placeholder="e.g. 2" required>
                </div>
                <div class="col-12">
                    <label for="postTechStack" class="form-label">Required tech stack</label>
                    <select multiple class="form-select" id="postTechStack" name="postTechStack" required>
                        <option value="Java">Java</option><option value="JavaScript">JavaScript</option>
                        <option value="Swift">Swift</option><option value="TypeScript">TypeScript</option>
                        <option value="Go">Go</option><option value="Kotlin">Kotlin</option><option value="Rust">Rust</option>
                        <option value="PHP">PHP</option><option value="HTML5">HTML5</option><option value="CSS3">CSS3</option>
                        <option value="GraphQL">GraphQL</option><option value="Raspberry Pi">Raspberry Pi</option>
                        <option value="Arduino">Arduino</option><option value="IoT (Internet of Things)">IoT (Internet of Things)</option>
                        <option value="Apache Kafka">Apache Kafka</option><option value="Elasticsearch">Elasticsearch</option>
                        <option value="Unity">Unity</option><option value="Game Development">Game Development</option>
                        <option value="Vue.js">Vue.js</option><option value="Angular">Angular</option>
                        <option value="React Native">React Native</option><option value="Flutter">Flutter</option>
                        <option value="Node.js">Node.js</option><option value="Express.js">Express.js</option>
                        <option value="Django">Django</option><option value="Flask">Flask</option>
                        <option value="Ruby on Rails">Ruby on Rails</option><option value="Laravel">Laravel</option>
                        <option value="TensorFlow">TensorFlow</option><option value="PyTorch">PyTorch</option>
                        <option value="Kubernetes">Kubernetes</option><option value="Docker">Docker</option>
                        <option value="Jenkins">Jenkins</option><option value="AWS (Amazon Web Services)">AWS (Amazon Web Services)</option>
                        <option value="Azure">Azure</option><option value="Google Cloud">Google Cloud</option>
                        <option value="DevOps">DevOps</option><option value="Blockchain">Blockchain</option>
                        <option value="Machine Learning">Machine Learning</option><option value="Artificial Intelligence">Artificial Intelligence</option>
                        <option value="Cybersecurity">Cybersecurity</option><option value="CISSP (Certified Information Systems Security Professional)">CISSP</option>
                        <option value="CompTIA Security+">CompTIA Security+</option><option value="Certified Ethical Hacker (CEH)">Certified Ethical Hacker (CEH)</option>
                        <option value="Scrum">Scrum</option><option value="Agile">Agile</option><option value="Kanban">Kanban</option>
                    </select>
                    <div class="form-hint">Tip: Hold Ctrl (Windows) or Command (Mac) to select multiple technologies.</div>
                </div>
                <div class="col-12 d-flex flex-wrap gap-2 pt-2">
                    <button type="submit" class="btn btn-primary px-4">Publish job&nbsp; →</button>
                    <a href="home" class="btn btn-outline-secondary">Cancel</a>
                </div>
            </div>
        </form>
    </section>
</main>
<footer class="footer">© 2026 JobPortal. Built to connect talent with opportunity.</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
<script>
    const description = document.getElementById("postDesc");
    const descriptionCount = document.getElementById("descriptionCount");

    function updateDescriptionCount() {
        descriptionCount.textContent = description.value.length;
    }

    description.addEventListener("input", updateDescriptionCount);
    updateDescriptionCount();
</script>

</body>
</html>