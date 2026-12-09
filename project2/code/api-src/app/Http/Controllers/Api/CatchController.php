<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\FishingCatch;
use App\Models\Trip;
use Illuminate\Http\Request;

class CatchController extends Controller
{
    // GET /api/catches
    public function index()
    {
        return response()->json(FishingCatch::all());
    }

    // GET /api/catches/{id}
    public function show($id)
    {
        return response()->json(
            FishingCatch::findOrFail($id)
        );
    }

    // POST /api/catches
    public function store(Request $request)
    {
        $data = $request->validate([
            'trip_id' => 'required|integer|min:1',
            'species' => 'required|string|max:100',
            'weight' => 'nullable|numeric|between:0,9999.99',
            'length' => 'nullable|numeric|between:0,9999.99',
            'notes' => 'nullable|string',
        ]);

        // Check that the fishing trip exists
        if (!Trip::find($data['trip_id'])) {
            return response()->json([
                'error' => 'Fishing trip not found'
            ], 404);
        }

        $catch = FishingCatch::create($data);

        return response()->json([
            'message' => 'Catch created successfully',
            'id' => $catch->id,
        ], 201);
    }

    // PUT /api/catches/{id}
    public function update(Request $request, $id)
    {
        $catch = FishingCatch::findOrFail($id);

        $data = $request->validate([
            'species' => 'required|string|max:100',
            'weight' => 'nullable|numeric|between:0,9999.99',
            'length' => 'nullable|numeric|between:0,9999.99',
            'notes' => 'nullable|string',
        ]);

        $catch->update($data);

        return response()->json([
            'message' => 'Catch updated successfully',
            'id' => $catch->id,
        ]);
    }

    // DELETE /api/catches/{id}
    public function destroy($id)
    {
        $catch = FishingCatch::findOrFail($id);

        $catch->delete();

        return response()->json([
            'message' => 'Catch deleted successfully',
            'id' => (int) $id,
        ]);
    }
}