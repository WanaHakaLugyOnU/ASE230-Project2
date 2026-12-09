# Fishing Tracker – Laravel API Source

## Overview

The `api-src/` directory contains the Laravel source files for my ASE 230 Project 2 Fishing Trip & Catch Tracking REST API.

The project converts my original PHP/PDO API from Project 1 into Laravel 13 using Eloquent models, controllers, database migrations, seeders, and Laravel Sanctum authentication.

The `setup.sh` script creates a Laravel application in `code/laravel/` and copies the files from `api-src/` into the generated application.

## Directory Structure

```text
api-src/
├── app/
│   ├── Http/Controllers/Api/
│   │   ├── AuthController.php
│   │   ├── TripController.php
│   │   └── CatchController.php
│   └── Models/
│       ├── Trip.php
│       └── FishingCatch.php
├── database/
│   ├── migrations/
│   │   ├── 2026_01_01_000001_create_trips_table.php
│   │   ├── 2026_01_01_000002_create_catches_table.php
│   │   └── 2026_11_27_181444_create_personal_access_tokens_table.php
│   └── seeders/
│       └── DatabaseSeeder.php
├── routes/
│   └── api.php
├── public/
│   └── test_client.html
└── README.md
```

## Laravel Components

### Models

- **Trip.php:** Represents fishing trips and defines the relationship between trips and catches.
- **FishingCatch.php:** Represents individual catches and associates each catch with a fishing trip.

### Controllers

- **TripController.php:** Handles creating, retrieving, updating, and deleting fishing trips.
- **CatchController.php:** Handles creating, retrieving, updating, and deleting catches.
- **AuthController.php:** Handles Sanctum login, Bearer token generation, and logout.

### Database

The migrations create the `trips`, `catches`, and `personal_access_tokens` tables.

The catches table references the trips table through `trip_id`.

`DatabaseSeeder.php` creates a demo user and sample fishing records for testing.

### API Routes

The `routes/api.php` file defines 10 resource endpoints, along with login and logout.

Two resource endpoints require Sanctum authentication:

- `POST /api/trips`
- `DELETE /api/trips/{id}`

The logout endpoint also requires authentication.

### Browser Test Client

The `public/test_client.html` file provides a browser interface for testing the API using JavaScript `fetch()` requests.

It tests API endpoints, authentication, validation, and error handling while displaying expected and actual HTTP status codes.

## Installation and Testing

From the parent `code/` directory:

```bash
bash setup.sh
```

To run the automated API tests:

```bash
bash test_curl.sh
```

To run the browser tests, open:

http://localhost:8000/test_client.html

## Verified Results

- All 10 CRUD endpoints tested successfully.
- 23 automated shell tests passed.
- 22 browser tests passed.
- Sanctum login, logout, and token revocation verified.
- Fresh Laravel installation and database migrations completed successfully.

## Source File Management

The `code/laravel/` directory is generated during setup and is excluded from the final submission.

All completed Laravel models, controllers, routes, migrations, seeders, and browser test files are maintained in `api-src/`.

The file-copy commands in `setup.sh` synchronize these files with the generated Laravel application.

## AI Assistance

ChatGPT was used to assist with troubleshooting technical issues and improving project documentation. 
