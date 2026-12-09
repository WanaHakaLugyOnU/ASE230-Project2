#!/usr/bin/env bash

# ASE 230 - Project 2
# Fishing Tracker Laravel API Tests

set -euo pipefail

BASE_URL="${BASE_URL:-http://localhost:8000}"
BASE_URL="${BASE_URL%/}"

DEMO_EMAIL="fishing@example.com"
DEMO_PASSWORD="Fishing123!"

PASS=0
FAIL=0

TOKEN=""
TRIP_ID=""
CATCH_ID=""

RESPONSE_FILE="$(mktemp)"

# Remove temporary response file on exit
cleanup() {
    rm -f "$RESPONSE_FILE"
}

trap cleanup EXIT

# ==========================================
# Send an HTTP request
# ==========================================

request() {
    local method="$1"
    local path="$2"
    local body="${3:-}"
    local auth="${4:-none}"

    local -a args=(
        -sS
        -o "$RESPONSE_FILE"
        -w '%{http_code}'
        -X "$method"
        -H "Accept: application/json"
    )

    if [[ "$method" == "POST" || "$method" == "PUT" ]]; then
        args+=(
            -H "Content-Type: application/json"
            --data "$body"
        )
    fi

    case "$auth" in
        valid)
            args+=(-H "Authorization: Bearer $TOKEN")
            ;;
        invalid)
            args+=(-H "Authorization: Bearer invalid-token")
            ;;
    esac

    HTTP_STATUS="$(curl "${args[@]}" "$BASE_URL$path")"
}

# ==========================================
# Check HTTP status
# ==========================================

check_status() {
    local label="$1"
    local expected="$2"

    if [[ "$HTTP_STATUS" == "$expected" ]]; then
        echo "PASS: $label (HTTP $HTTP_STATUS)"
        PASS=$((PASS + 1))
    else
        echo "FAIL: $label"
        echo "Expected: $expected"
        echo "Actual: $HTTP_STATUS"
        cat "$RESPONSE_FILE"
        echo
        FAIL=$((FAIL + 1))
    fi
}

# ==========================================
# Extract a JSON field
# ==========================================

json_field() {
    python3 - "$RESPONSE_FILE" "$1" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as f:
    data = json.load(f)

print(data[sys.argv[2]])
PY
}

# ==========================================
# Test login
# ==========================================

echo "======================================"
echo "Fishing Tracker API Tests"
echo "======================================"

LOGIN_JSON="{\"email\":\"$DEMO_EMAIL\",\"password\":\"$DEMO_PASSWORD\"}"

request POST /api/login "$LOGIN_JSON"

check_status "POST /api/login" 200

if [[ "$HTTP_STATUS" == "200" ]]; then
    TOKEN="$(json_field token)"
fi

if [[ -n "$TOKEN" ]]; then
    echo "PASS: Sanctum token received"
    PASS=$((PASS + 1))
else
    echo "FAIL: No Sanctum token received"
    FAIL=$((FAIL + 1))
    exit 1
fi


# ==========================================
# Fishing Trip Endpoint Tests
# ==========================================

echo
echo "Testing fishing trip endpoints..."

# GET /api/trips
request GET /api/trips
check_status "GET all trips" 200

# POST /api/trips - missing token
TRIP_JSON='{"location":"Automated Test Lake","trip_date":"2026-11-27","weather":"Sunny","notes":"API testing"}'

request POST /api/trips "$TRIP_JSON" none
check_status "POST trip without token" 401

# POST /api/trips - invalid token
request POST /api/trips "$TRIP_JSON" invalid
check_status "POST trip with invalid token" 401

# POST /api/trips - valid token
request POST /api/trips "$TRIP_JSON" valid
check_status "POST trip with valid token" 201

TRIP_ID="$(json_field id)"

# GET /api/trips/{id}
request GET "/api/trips/$TRIP_ID"
check_status "GET trip by ID" 200

# PUT /api/trips/{id}
UPDATED_TRIP='{"location":"Updated Test Lake","trip_date":"2026-11-27","weather":"Cloudy","notes":"Updated by test script"}'

request PUT "/api/trips/$TRIP_ID" "$UPDATED_TRIP"
check_status "PUT update trip" 200


# ==========================================
# Fishing Catch Endpoint Tests
# ==========================================

echo
echo "Testing fishing catch endpoints..."

# GET /api/catches
request GET /api/catches
check_status "GET all catches" 200

# POST /api/catches
CATCH_JSON="{\"trip_id\":$TRIP_ID,\"species\":\"Saugeye\",\"weight\":2.5,\"length\":15.0,\"notes\":\"Automated test catch\"}"

request POST /api/catches "$CATCH_JSON"
check_status "POST create catch" 201

CATCH_ID="$(json_field id)"

# GET /api/catches/{id}
request GET "/api/catches/$CATCH_ID"
check_status "GET catch by ID" 200

# PUT /api/catches/{id}
UPDATED_CATCH='{"species":"Crappie","weight":1.25,"length":12.0,"notes":"Updated by test script"}'

request PUT "/api/catches/$CATCH_ID" "$UPDATED_CATCH"
check_status "PUT update catch" 200

# A trip containing catches cannot be deleted
request DELETE "/api/trips/$TRIP_ID" "" valid
check_status "DELETE trip containing catches" 409

# DELETE /api/catches/{id}
request DELETE "/api/catches/$CATCH_ID"
check_status "DELETE catch" 200


# ==========================================
# Protected DELETE and Logout Tests
# ==========================================

echo
echo "Testing protected deletion..."

# DELETE trip without token
request DELETE "/api/trips/$TRIP_ID" "" none
check_status "DELETE trip without token" 401

# DELETE trip with invalid token
request DELETE "/api/trips/$TRIP_ID" "" invalid
check_status "DELETE trip with invalid token" 401

# DELETE trip with valid token
request DELETE "/api/trips/$TRIP_ID" "" valid
check_status "DELETE trip with valid token" 200

# Missing required trip fields with valid authentication
request POST /api/trips '{"weather":"Sunny"}' valid
check_status "POST trip validation error" 422
# Logout
request POST /api/logout "" valid
check_status "POST logout" 200

# Revoked token should no longer work
request POST /api/trips "$TRIP_JSON" valid
check_status "Revoked token rejected" 401

# ==========================================
# Error Handling Tests
# ==========================================

echo
echo "Testing error handling..."

request GET /api/trips/999999
check_status "GET nonexistent trip" 404

request GET /api/catches/999999
check_status "GET nonexistent catch" 404

request POST /api/trips '{"weather":"Sunny"}' none
check_status "Unauthenticated invalid trip" 401


# ==========================================
# Final Test Summary
# ==========================================

echo
echo "======================================"
echo "TEST SUMMARY"
echo "======================================"
echo "Passed: $PASS"
echo "Failed: $FAIL"
echo "======================================"

if (( FAIL > 0 )); then
    exit 1
fi

exit 0

