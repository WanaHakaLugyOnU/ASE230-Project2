<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('catches', function (Blueprint $table) {
            $table->id();
            $table->foreignId('trip_id')
                  ->constrained('trips')
                  ->restrictOnDelete();

            $table->string('species', 100);
            $table->decimal('weight', 6, 2)->nullable();
            $table->decimal('length', 6, 2)->nullable();
            $table->text('notes')->nullable();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('catches');
    }
};