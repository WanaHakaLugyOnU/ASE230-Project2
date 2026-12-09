<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Trip;
use Illuminate\Http\Request;

class TripController extends Controller
{
    // GET /api/trips
    public function index()
    {
        return response()->json(Trip::all());
    }

    // GET /api/trips/{id}
    public function show($id)
    {
        return response()->json(Trip::findOrFail($id));
    }

    // POST /api/trips
    public function store(Request $request)
    {
        $data = $request->validate([
            'location' => 'required|string|max:255',
            'trip_date' => 'required|date_format:Y-m-d',
            'weather' => 'nullable|string|max:100',
            'notes' => 'nullable|string',
        ]);

        $trip = Trip::create($data);

        return response()->json([
            'message' => 'Trip created successfully',
            'id' => $trip->id,
        ], 201);
    }

    // PUT /api/trips/{id}
    public function update(Request $request, $id)
    {
        $trip = Trip::findOrFail($id);

        $data = $request->validate([
            'location' => 'required|string|max:255',
            'trip_date' => 'required|date_format:Y-m-d',
            'weather' => 'nullable|string|max:100',
            'notes' => 'nullable|string',
        ]);

        $trip->update($data);

        return response()->json([
            'message' => 'Trip updated successfully',
            'id' => $trip->id,
        ]);
    }

    // DELETE /api/trips/{id}
    public function destroy($id)
    {
        $trip = Trip::findOrFail($id);

        if ($trip->catches()->exists()) {
            return response()->json([
                'error' => 'Cannot delete a trip with existing catches',
                'catch_count' => $trip->catches()->count(),
            ], 409);
        }

        $trip->delete();

        return response()->json([
            'message' => 'Trip deleted successfully',
            'id' => (int) $id,
        ]);
    }
}