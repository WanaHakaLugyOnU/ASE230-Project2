---
marp: true
size: 4:3
---

# Project 2 Plan

**Project:** Fishing Trip & Catch Tracking REST API

**Course:** ASE 230 – Server-Side Web Development

**Submission Deadline:** December 11, 2026, at 11:59 PM (verify in Canvas).

---

## Project 2 Submission Date

1. **When (Plan):** December 9, 2026
2. **When (Actual):** Not yet submitted
3. **Comment:** The goal is to submit early to allow time for final verification and any corrections. Development, testing, and GitHub Pages publication were completed before the planned submission date.

---

## Planned Work

| # | Work | Module | Planned | Actual |
|---|---|---|---|---|
| 1 | Rebuild 10 Fishing Tracker endpoints using Laravel and Eloquent | 2 | Before API testing | Nov. 27 |
| 2 | Configure Sanctum login, logout, and protected endpoints | 2 | Before API testing | Nov. 27 |
| 3 | Complete automated cURL and HTML browser tests | 2 | Before deployment | Nov. 27 |
| 4 | Configure Docker Compose with NGINX, PHP, and MySQL | 3 | Before fresh-install testing | Nov. 27 |
| 5 | Verify `setup.sh` using a fresh installation | 3 | Before documentation | Nov. 27 |
| 6 | Create Hugo documentation and project screenshots | 3 | Before GitHub publication | Nov. 27 |
| 7 | Publish with GitHub Actions and verify a second update | 3 | Before final submission | Nov. 27 |

---

## Project 2 Milestones

### Milestone 1: Laravel API and Tests

1. **What:** Rebuild the Fishing Tracker REST API using Laravel 13, Eloquent models, migrations, seeders, and Sanctum authentication. Test all 10 resource endpoints.
2. **When (Plan):** Before beginning the final Docker deployment testing.
3. **When (Actual):** November 27, 2026
4. **Comment:** Completed 23 automated cURL tests and 22 browser-based tests with zero failures. Verified authentication, validation, missing resources, and deletion conflicts.

---

### Milestone 2: Docker and One-Command Deployment

1. **What:** Configure Docker Compose with NGINX, PHP 8.4-FPM, and MySQL 8.0. Verify that `bash setup.sh` installs and deploys the application from a clean copy.
2. **When (Plan):** Before publishing the project documentation.
3. **When (Actual):** November 27, 2026
4. **Comment:** Resolved container networking, file permissions, and missing migration issues. Successfully installed Laravel and Sanctum from scratch, ran all six migrations, and passed all 23 API tests against the fresh installation.

---

### Milestone 3: Hugo Site and GitHub Actions

1. **What:** Create a Hugo documentation website containing an API tutorial, Docker deployment guide, project information, and screenshots. Publish the site using GitHub Actions and verify a second update.
2. **When (Plan):** Before final submission.
3. **When (Actual):** November 27, 2026
4. **Comment:** Created and published the Fishing Tracker website. Resolved a GitHub Pages deployment artifact issue by separating the build and deployment jobs. Verified successful automatic publication of a second content update.

**Published Website:** https://wanahakalugyonu.github.io/

---

## Final Submission

1. **What:** Review the project files, verify the submission structure, and create the final ZIP.
2. **When (Plan):** December 9, 2026
3. **When (Actual):** Pending
4. **Comment:** Ensure the ZIP includes the permanent Laravel source files, Hugo documentation, GitHub Actions submission workflow, project plan, and README files. Exclude generated Laravel files, Hugo build output, Docker data, and hidden files.
