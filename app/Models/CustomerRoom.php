<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class CustomerRoom extends Model
{
    use HasFactory;

    protected $table = 'customer_rooms'; // Tên bảng trong CSDL

    protected $fillable = [
        'customer_id',
        'movie_id',
        'room_id',
        'date_booked',
        'date_to_watch',
        'time_slots',
        'price',
    ];

    // Quan hệ với Customer (nếu bảng là customers, thì sử dụng Customers::class)
    public function customer()
    {
        return $this->belongsTo(Customers::class, 'customer_id');
    }

    // Quan hệ với Movie
    public function movie()
    {
        return $this->belongsTo(Movie::class, 'movie_id');
    }

    // Quan hệ với Room
    public function room()
    {
        return $this->belongsTo(Room::class, 'room_id');
    }
}
