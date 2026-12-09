<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\TripController;
use App\Http\Controllers\Api\CatchController;

// Authentication
Route::post('/login', [AuthController::class, 'login']);

// Public fishing trip endpoints
Route::get('/trips', [TripController::class, 'index']);
Route::get('/trips/{id}', [TripController::class, 'show']);
Route::put('/trips/{id}', [TripController::class, 'update']);

// Public fishing catch endpoints
Route::get('/catches', [CatchController::class, 'index']);
Route::get('/catches/{id}', [CatchController::class, 'show']);
Route::post('/catches', [CatchController::class, 'store']);
Route::put('/catches/{id}', [CatchController::class, 'update']);
Route::delete('/catches/{id}', [CatchController::class, 'destroy']);

// Protected endpoints - Sanctum Bearer Token required
Route::middleware('auth:sanctum')->group(function () {

    Route::post('/trips', [TripController::class, 'store']);
    Route::delete('/trips/{id}', [TripController::class, 'destroy']);

    Route::post('/logout', [AuthController::class, 'logout']);
});