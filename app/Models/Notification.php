<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Notification extends Model
{
    use HasFactory;

    protected $table = 'notifications';

    protected $fillable = [
        'name',
        'content',
        'date',
        'image',
        'is_read',
    ];

    protected $dates = [
        'date',
    ];
}