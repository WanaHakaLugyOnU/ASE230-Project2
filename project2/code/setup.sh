#!/usr/bin/env bash

# ASE 230 - Project 2
# Fishing Tracker Laravel API
# Docker Setup Script

set -euo pipefail

# ==========================================
# STEP 1: Find the project directory
# ==========================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting Fishing Tracker setup..."

# ==========================================
# STEP 2: Check Docker availability
# ==========================================

if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: Docker is not installed."
    exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
    echo "ERROR: Docker Compose is unavailable."
    exit 1
fi

if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker is not running."
    exit 1
fi

echo "Docker and Docker Compose are available."

# ==========================================
# STEP 3: Configure MySQL environment
# ==========================================

if [[ ! -f env.example ]]; then
    echo "ERROR: env.example is missing."
    exit 1
fi

if [[ ! -f .env ]]; then
    cp env.example .env
fi

echo "MySQL environment configured."

# ==========================================
# STEP 4: Build Docker images
# ==========================================

echo "Building Docker images..."

docker compose build

# ==========================================
# STEP 5: Start MySQL
# ==========================================

echo "Starting MySQL..."

docker compose up -d --wait mysql

# ==========================================
# STEP 6: Create Laravel if necessary
# ==========================================


if [[ ! -f laravel/artisan ]]; then
    echo "Creating Laravel 13 project..."

    mkdir -p laravel

    # Remove any incomplete Laravel installation
    if [[ -n "$(ls -A laravel)" ]]; then
        echo "ERROR: laravel/ is not empty but artisan is missing."
        echo "Inspect the folder before retrying."
        exit 1
    fi

    docker compose run --rm php \
        composer create-project \
        laravel/laravel . "^13.0" \
        --no-interaction
else
    echo "Existing Laravel project found."
fi

# Ensure the WSL user owns the generated Laravel files
docker compose run --rm --user root php \
    chown -R "$(id -u):$(id -g)" /var/www/html

echo "Initial Laravel preparation completed."


# ==========================================
# STEP 7: Configure Laravel environment
# ==========================================

echo "Configuring Laravel..."

# Read the demo MySQL settings
set -a
source .env
set +a

# Create Laravel's environment file if missing
if [[ ! -f laravel/.env ]]; then
    cp laravel/.env.example laravel/.env
fi

# Configure database connection
sed -i "s/^DB_CONNECTION=.*/DB_CONNECTION=mysql/" laravel/.env

for setting in \
    "DB_HOST=mysql" \
    "DB_PORT=3306" \
    "DB_DATABASE=$MYSQL_DATABASE" \
    "DB_USERNAME=$MYSQL_USER" \
    "DB_PASSWORD=$MYSQL_PASSWORD"
do
    key="${setting%%=*}"

    if grep -q "^${key}=" laravel/.env; then
        sed -i "s|^${key}=.*|${setting}|" laravel/.env
    else
        printf '%s\n' "$setting" >> laravel/.env
    fi
done

# Install Sanctum if it is not installed
if ! grep -q '"laravel/sanctum"' laravel/composer.json; then
    docker compose run --rm php composer require laravel/sanctum
fi

# Generate application key only if missing
if ! grep -Eq '^APP_KEY=base64:.+' laravel/.env; then
    docker compose run --rm php php artisan key:generate --force
fi


# ==========================================
# STEP 8: Copy Fishing Tracker source files
# ==========================================

echo "Copying Fishing Tracker API files..."

cp -r api-src/app/Http/Controllers/Api \
    laravel/app/Http/Controllers/

cp -r api-src/app/Models/. \
    laravel/app/Models/

cp api-src/routes/api.php \
    laravel/routes/api.php

cp -r api-src/database/migrations/. \
    laravel/database/migrations/

cp -r api-src/database/seeders/. \
    laravel/database/seeders/

cp api-src/public/test_client.html \
    laravel/public/test_client.html

echo "Fishing Tracker source files copied."


# ==========================================
# STEP 9: Register Laravel API routes
# ==========================================

echo "Registering API routes..."

# Laravel 13 uses bootstrap/app.php to register routes.
if ! grep -q "api:" laravel/bootstrap/app.php; then
    sed -i "/web: __DIR__.'\\/..\\/routes\\/web.php',/a\\        api: __DIR__.'/../routes/api.php'," \
        laravel/bootstrap/app.php
fi


# ==========================================
# STEP 10: Enable Sanctum tokens
# ==========================================

echo "Configuring Sanctum User model..."

if ! grep -q "HasApiTokens" laravel/app/Models/User.php; then
    sed -i '/use Illuminate\\Foundation\\Auth\\User as Authenticatable;/a use Laravel\\Sanctum\\HasApiTokens;' \
        laravel/app/Models/User.php

    sed -i '/use HasFactory, Notifiable;/c\\    use HasApiTokens, HasFactory, Notifiable;' \
        laravel/app/Models/User.php
fi


# ==========================================
# STEP 11: Start Docker services
# ==========================================

# Ensure Laravel's writable directories are accessible
docker compose run --rm --user root php sh -c '
chown -R www-data:www-data storage bootstrap/cache
chmod -R ug+rwX storage bootstrap/cache
'
echo "Starting Fishing Tracker containers..."

docker compose up -d --wait


# ==========================================
# STEP 12: Run migrations and seeders
# ==========================================

echo "Running database migrations..."

docker compose exec -T php php artisan migrate --force

echo "Running database seeders..."

docker compose exec -T php php artisan db:seed --force


# ==========================================
# STEP 13: Display setup information
# ==========================================

echo ""
echo "Fishing Tracker setup completed!"
echo "API: http://localhost:8000/api/trips"
echo "Test client: http://localhost:8000/test_client.html"
echo ""
echo "To stop: docker compose down"
