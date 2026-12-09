# ASE 230 – Project 2: Fishing Trip & Catch Tracking API

## Project Overview

This project converts my Project 1 Fishing Trip & Catch Tracking REST API from PHP and PDO into a Laravel 13 application.

The API allows users to record fishing trips and catches, update fishing records, retrieve fishing history, and delete records. Laravel Eloquent provides database access, MySQL stores the records, and Laravel Sanctum provides Bearer token authentication.

The application runs in Docker containers using PHP 8.4-FPM, MySQL 8.0, and NGINX.

## Project Structure

```text
project2/
├── code/
│   ├── setup.sh
│   ├── docker-compose.yml
│   ├── env.example
│   ├── test_curl.sh
│   ├── docker/
│   │   ├── nginx/nginx.conf
│   │   ├── php/Dockerfile
│   │   └── mysql/Dockerfile
│   └── api-src/
│       ├── README.md
│       ├── routes/api.php
│       ├── app/
│       │   ├── Models/
│       │   │   ├── Trip.php
│       │   │   └── FishingCatch.php
│       │   └── Http/Controllers/Api/
│       │       ├── AuthController.php
│       │       ├── TripController.php
│       │       └── CatchController.php
│       ├── database/
│       │   ├── migrations/
│       │   └── seeders/
│       └── public/test_client.html
├── presentation/
├── plan/
└── README.md
```

The `code/laravel/` directory is generated during installation and is not included in the final submission. The permanent Laravel application source files are stored under `code/api-src/`.

## Project Links

- **Project 2 Code Repository:** https://github.com/WanaHakaLugyOnU/ASE230-Project2
- **Hugo Documentation Repository:** https://github.com/WanaHakaLugyOnU/wanahakalugyonu.github.io
- **Published Website:** https://wanahakalugyonu.github.io/

## REST API Endpoints

All endpoints use the `/api` prefix.

| # | Method | Endpoint | Authentication |
|---|---|---|---|
| 1 | GET | `/api/trips` | Public |
| 2 | GET | `/api/trips/{id}` | Public |
| 3 | POST | `/api/trips` | Bearer token required |
| 4 | PUT | `/api/trips/{id}` | Public |
| 5 | DELETE | `/api/trips/{id}` | Bearer token required |
| 6 | GET | `/api/catches` | Public |
| 7 | GET | `/api/catches/{id}` | Public |
| 8 | POST | `/api/catches` | Public |
| 9 | PUT | `/api/catches/{id}` | Public |
| 10 | DELETE | `/api/catches/{id}` | Public |
| – | POST | `/api/login` | Public |
| – | POST | `/api/logout` | Bearer token required |

The application uses Laravel validation and returns appropriate HTTP status codes, including:

- `200 OK` – Successful request.
- `201 Created` – New record created.
- `401 Unauthorized` – Missing, invalid, or revoked authentication token.
- `404 Not Found` – Requested record does not exist.
- `409 Conflict` – Attempt to delete a trip containing catches.
- `422 Unprocessable Content` – Submitted data fails validation.

## Installation

### Prerequisites

- Docker Desktop with Docker Compose
- WSL2 with Ubuntu when running on Windows
- Internet access to download Docker images and Laravel dependencies

Local installations of PHP, Composer, and MySQL are not required.

### Deploy the Application

From the `code/` directory, run:

```bash
bash setup.sh
```

The setup script automatically:

1. Checks Docker and Docker Compose.
2. Creates the Docker environment configuration when needed.
3. Builds the PHP and MySQL images.
4. Starts the MySQL database.
5. Creates a Laravel 13 application if one does not exist.
6. Installs Laravel Sanctum.
7. Configures the Laravel database connection.
8. Copies the Fishing Tracker models, controllers, routes, migrations, seeders, and browser client from `api-src/`.
9. Registers API routes and configures Sanctum authentication.
10. Starts NGINX, PHP, and MySQL.
11. Runs database migrations and seeders.

After installation, the application is available at:

**API:** http://localhost:8000/api/trips

**Browser test client:** http://localhost:8000/test_client.html

The setup script can also be executed again against an existing installation.

## Demo Authentication

The seeded development account is:

**Email:** `fishing@example.com`

**Password:** `Fishing123!`

These credentials are only for local classroom testing.

To obtain a Sanctum token:

```bash
curl -X POST http://localhost:8000/api/login \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  -d '{"email":"fishing@example.com","password":"Fishing123!"}'
```

The response includes a Bearer token, which can be passed in the `Authorization` header when accessing protected endpoints. Logging out revokes the current token.

## Testing

### Automated Shell Tests

From the `code/` directory:

```bash
bash test_curl.sh
```

The script tests all 10 CRUD endpoints, Sanctum authentication, missing and invalid tokens, token revocation, validation errors, missing records, and deletion conflicts.

**Verified results:**

```text
TEST SUMMARY
Passed: 23
Failed: 0
```

### Browser Testing

Open http://localhost:8000/test_client.html.

The HTML client uses JavaScript `fetch()` to test API requests. It logs in with Sanctum, creates and updates fishing records, tests protected endpoints, checks expected and actual HTTP statuses, and cleans up temporary records.

**Verified results: 22 passed, 0 failed.**

The HTML test client must be opened through NGINX using `http://localhost:8000/`, not directly through a `file://` URL.

### Fresh Installation Verification

The project was also tested in a separate directory with:

- No existing Laravel application.
- A new Docker Compose project.
- A new MySQL database volume.
- Port 8001 to avoid conflicting with the development installation.

Laravel 13, Sanctum, all six migrations, and the database seeder installed successfully. The fresh installation returned HTTP 200 for `GET /api/trips`, and all 23 automated shell tests passed.

## Stop or Reset the Application

From `code/`:

```bash
docker compose down
```

This stops the containers while preserving the MySQL volume.

To remove the containers and their database volume:

```bash
docker compose down -v
```

**Warning:** The second command deletes database data.


## Hugo Documentation Site

The Fishing Tracker documentation website was created using Hugo and published through GitHub Pages.

**Published Website:** https://wanahakalugyonu.github.io/

**GitHub Repository:** https://github.com/WanaHakaLugyOnU/wanahakalugyonu.github.io

The Hugo source files are included in the `presentation/` directory.

The documentation includes:

- **Home:** Project overview, technologies, and testing results.
- **About:** Background information and project details.
- **Projects:** Links to the API tutorial and Docker deployment documentation.
- **API Tutorial:** Documentation for all 10 REST API endpoints, Sanctum authentication, request examples, and responses.
- **Docker Deployment:** Docker Compose architecture, installation instructions, testing results, screenshots, and troubleshooting information.

### GitHub Actions Deployment

The website is automatically built and published using GitHub Actions when changes are pushed to the `main` branch.

The deployment workflow installs Hugo, generates the production website using `hugo --minify`, uploads the generated files, and deploys them to GitHub Pages.

The initial deployment and a subsequent content update were successfully completed.

The second update added a Deployment Verification section to the homepage, confirming that changes pushed to GitHub are automatically published.

### Build Locally

From the `presentation/` directory:

```bash
hugo server -D
```

Preview the website at http://localhost:1313/.

To generate the production website:

```bash
hugo --minify
```

The generated `presentation/public/` directory is excluded from the final Canvas submission.

## Sources and Adaptations

| Source | What I adapted | Changes made |
|---|---|---|
| ASE 230 Project 1 | Fishing Trip & Catch Tracking REST API | Rebuilt the original PHP/PDO implementation using Laravel 13, Eloquent models, controllers, migrations, and validation |
| Module 2 – Laravel Bearer Token APIs | Sanctum authentication and API testing examples | Adapted login, Bearer token authorization, logout, protected endpoints, and automated tests for Fishing Tracker |
| Module 3 – Containerizing Laravel with Docker | Docker Compose, PHP-FPM, MySQL, NGINX, and deployment script examples | Configured three Docker services, database networking, health checks, and a one-command `setup.sh` deployment |
| Module 3 – Hugo Portfolio | Hugo layouts, page structure, Markdown content, and CSS | Created Fishing Tracker documentation covering the API, authentication, Docker deployment, and testing |
| Module 3 – GitHub.io Hugo Deployment | GitHub Actions workflow and GitHub Pages publishing process | Adapted the workflow to build the Hugo website, upload the generated site, and deploy through GitHub Actions |

### AI Assistance

ChatGPT was used to assist with troubleshooting technical issues and improving project documentation.

