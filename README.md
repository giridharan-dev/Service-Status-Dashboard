# Service Status Dashboard

[![Deploy](https://github.com/giridharan-dev/Service-Status-Dashboard/actions/workflows/deploy.yml/badge.svg)](https://github.com/giridharan-dev/Service-Status-Dashboard/actions)

A real-time dashboard that checks whether services are up, shows response times, and auto-refreshes every 30 seconds.

![Dashboard](screenshot.png)

**Live demo:** [View the dashboard](http://demo-status-dashboard.s3-website-us-east-1.amazonaws.com)

**Docker image:** [travisbickle24/service-status-dashboard](https://hub.docker.com/r/travisbickle24/service-status-dashboard)

## Features
- Live up/down status for each service
- Response time in milliseconds
- Auto-refresh every 30 seconds plus a manual refresh button
- Services configured through a simple `services.json` file
- Automated deployment to AWS S3 on every push

## Tech Stack
HTML, CSS, JavaScript, Docker, Nginx, GitHub Actions, AWS S3

## Architecture

```mermaid
flowchart LR
    A[Developer] -->|git push| B[GitHub Actions]
    B --> C[Docker Hub]
    B --> D[AWS S3]
    D --> E[Browser]
```

## Project Structure
```
Service-Status-Dashboard/
├── index.html
├── services.json
├── Dockerfile
└── .github/workflows/deploy.yml
```

## Run Locally
```bash
docker build -t status-dashboard .
docker run -p 8080:80 status-dashboard
```
Open http://localhost:8080

## Add Your Own Services
Edit `services.json`:
```json
[
  { "name": "My Service", "url": "https://example.com/health" }
]
```
The service must allow CORS for the browser to read its response.

## CI/CD Pipeline
On every push to `main`, GitHub Actions:
1. Checks out the code
2. Validates `services.json`
3. Builds the Docker image and pushes it to Docker Hub
4. Authenticates to AWS using repository secrets
5. Syncs the site files to the S3 bucket

## Required GitHub Secrets and Variables
- `AWS_ACCESS_KEY_ID` (secret)
- `AWS_SECRET_ACCESS_KEY` (secret)
- `S3_BUCKET` (secret)
- `DOCKER_PASSWORD` (secret, a Docker Hub access token)
- `DOCKER_USER_NAME` (variable)

## What I Learned
- Containerizing a static site with Nginx
- Building a CI/CD pipeline with GitHub Actions
- Hosting a static website on AWS S3
- Handling CORS and timeouts in frontend fetch calls
