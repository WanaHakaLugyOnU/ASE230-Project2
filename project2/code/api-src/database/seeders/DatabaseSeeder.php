<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Models\Trip;
use App\Models\FishingCatch;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // Create demo user for Sanctum authentication
        User::updateOrCreate(
            ['email' => 'fishing@example.com'],
            [
                'name' => 'Fishing Tracker Demo',
                'password' => Hash::make('Fishing123!'),
            ]
        );

        // Create the first fishing trip
        $trip1 = Trip::firstOrCreate(
            [
                'location' => 'East Fork Lake',
                'trip_date' => '2026-10-12',
            ],
            [
                'weather' => 'Sunny',
                'notes' => 'Bass fishing near the shoreline',
            ]
        );

        // Create the second fishing trip
        $trip2 = Trip::firstOrCreate(
            [
                'location' => 'Caesar Creek Lake',
                'trip_date' => '2026-10-19',
            ],
            [
                'weather' => 'Cloudy',
                'notes' => 'Fishing near submerged structure',
            ]
        );

        // Add catches to the first trip
        FishingCatch::firstOrCreate(
            [
                'trip_id' => $trip1->id,
                'species' => 'Largemouth Bass',
            ],
            [
                'weight' => 3.50,
                'length' => 18.25,
                'notes' => 'Caught near the shoreline',
            ]
        );

        FishingCatch::firstOrCreate(
            [
                'trip_id' => $trip1->id,
                'species' => 'Bluegill',
            ],
            [
                'weight' => 0.75,
                'length' => 8.50,
                'notes' => 'Caught using a small jig',
            ]
        );

        // Add a catch to the second trip
        FishingCatch::firstOrCreate(
            [
                'trip_id' => $trip2->id,
                'species' => 'Saugeye',
            ],
            [
                'weight' => 2.50,
                'length' => 16.00,
                'notes' => 'Caught near submerged structure',
            ]
        );
    }
}