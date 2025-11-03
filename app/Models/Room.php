<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Room extends Model
{
    use HasFactory;

    protected $fillable = ['name', 'description', 'price_room'];

    public function tickets()
{
    return $this->hasMany(CustomerRoom::class);
}
public function customerRooms()
{
    return $this->hasMany(CustomerRoom::class, 'room_id');
}

}
