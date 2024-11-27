<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Customers; // Import class Customer

class Favorite extends Model
{
    use HasFactory;

    protected $table = 'favorites'; // Tên bảng
    protected $fillable = ['customer_id', 'movie_id']; // Các cột được phép gán giá trị

    // Quan hệ với bảng Customer
    public function customer()
    {
        return $this->belongsTo(Customers::class, 'customer_id');
    }

    // Quan hệ với bảng Movie
    public function movie()
    {
        return $this->belongsTo(Movie::class, 'movie_id');
    }
    
}
