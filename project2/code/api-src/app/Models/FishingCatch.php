<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class FishingCatch extends Model
{
    protected $table = 'catches';

    public $timestamps = false;

    protected $fillable = [
        'trip_id',
        'species',
        'weight',
        'length',
        'notes',
    ];

    public function trip(): BelongsTo
    {
        return $this->belongsTo(Trip::class, 'trip_id');
    }
}