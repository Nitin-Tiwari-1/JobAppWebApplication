# JobPortal

JobPortal is a Spring Boot and JSP application for posting and browsing job opportunities.

## Features

- Post jobs with profile, description, experience, and technology requirements
- Limit job descriptions to 350 characters
- View all published jobs
- Responsive Bootstrap interface

## Prerequisites

- Java 21
- Apache Maven 3.9 or newer

## Run the application

```powershell
.\mvnw.cmd spring-boot:run
```

Open `http://localhost:8080` in a browser.

## Build and test

```powershell
.\mvnw.cmd clean test
.\mvnw.cmd clean package
```

The packaged JAR is created in `target/`.
