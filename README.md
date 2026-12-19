# Service Status Dashboard

[![Deploy](https://github.com/giridharan-dev/Service-Status-Dashboard/actions/workflows/deploy.yml/badge.svg)](https://github.com/giridharan-dev/Service-Status-Dashboard/actions)

A real-time dashboard that checks whether services are up, shows response times, and auto-refreshes every 30 seconds.

![Dashboard](screenshot.png)

**Live demo:** [View the dashboard](http://demo-status-dashboard.s3-website-us-east-1.amazonaws.com)

## Features
- Live up/down status for each service
- Response time in milliseconds
- Auto-refresh every 30 seconds plus a manual refresh button
- Services configured through a simple `services.json` file
- Automated deployment to AWS S3 on every push

## Tech Stack
HTML, CSS, JavaScript, Docker, Nginx, GitHub Actions, AWS S3

## Project Structure
```
status-dashboard/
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
1. Validates `services.json`
2. Configures AWS credentials from repository secrets
3. Syncs the files to the S3 bucket

## Required GitHub Secrets
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `S3_BUCKET`

## What I Learned
- Containerizing a static site with Nginx
- Building a CI/CD pipeline with GitHub Actions
- Hosting a static website on AWS S3
- Handling CORS and timeouts in frontend fetch calls
