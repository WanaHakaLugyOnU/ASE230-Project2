# Fishing Tracker – Hugo Documentation Site

## Overview

This directory contains the Hugo documentation website for my ASE 230 Project 2 Fishing Trip & Catch Tracking REST API.

The website documents the Laravel API, Sanctum authentication, Docker deployment, and testing procedures.

**Published website:** https://wanahakalugyonu.github.io/

## Site Structure

```text
presentation/
├── hugo.toml
├── content/
│   ├── _index.md
│   ├── about.md
│   └── projects/
│       ├── _index.md
│       ├── api-tutorial.md
│       └── docker-deployment.md
├── layouts/
│   └── _default/
│       ├── baseof.html
│       ├── home.html
│       ├── list.html
│       └── single.html
├── static/
│   ├── css/style.css
│   └── images/
│       ├── docker-ps.png
│       ├── curl-tests.png
│       └── browser-tests.png
├── github/
│   └── workflows/hugo.yml
├── gitignore
└── README.md
```

## Documentation Pages

- **Home:** Project overview, technologies, and testing results.
- **About:** Background and technical skills.
- **Projects:** Links to the project documentation.
- **API Tutorial:** All 10 CRUD endpoints, Sanctum authentication, requests, responses, and HTTP status codes.
- **Docker Deployment:** Container architecture, installation instructions, testing, screenshots, and troubleshooting.

## Build and Preview

From the `presentation/` directory:

```bash
hugo server -D
```

Preview locally at http://localhost:1313/.

Build the production website:

```bash
hugo --minify
```

The generated `public/` directory is excluded from the final submission.

## GitHub Pages Deployment

The documentation is published through GitHub Actions.

**Repository:** https://github.com/WanaHakaLugyOnU/wanahakalugyonu.github.io

**Website:** https://wanahakalugyonu.github.io/

The deployed repository contains `.github/workflows/hugo.yml` and `.gitignore`.

The Canvas submission includes the equivalent files without leading dots:

- `github/workflows/hugo.yml`
- `gitignore`

The GitHub Actions workflow builds the Hugo site and deploys it to GitHub Pages whenever changes are pushed to the `main` branch.

The initial deployment and a subsequent content update were successfully published.

## Verification

- Hugo v0.154.5 Extended
- Production Hugo build completed successfully
- 12 generated pages
- Three project screenshots included
- Published website verified
- Second GitHub Actions deployment completed successfully

## Sources and Adaptations

| Source | Adaptation |
|---|---|
| Module 3 – Hugo Portfolio | Hugo page structure, layouts, and CSS approach adapted for Fishing Tracker documentation |
| Module 3 – GitHub.io Hugo Deployment | GitHub Actions workflow adapted for the published Fishing Tracker website |
| ASE 230 Project 1 | Original Fishing Tracker API content converted into Laravel and Docker documentation |
