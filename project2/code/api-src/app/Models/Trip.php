<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Trip extends Model
{
    protected $table = 'trips';

    public $timestamps = false;

    protected $fillable = [
        'location',
        'trip_date',
        'weather',
        'notes',
    ];

    public function catches(): HasMany
    {
        return $this->hasMany(FishingCatch::class, 'trip_id');
    }
}
