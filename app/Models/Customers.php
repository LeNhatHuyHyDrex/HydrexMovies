<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Customers extends Model
{
    use HasFactory;
    public $timestamps = false;
    protected $table = 'customers';
    protected $fillable = [
        'name',
        'email',
        'password',
        'date_created',
        'status'
    ];
    public function customer_buy(){
        return $this->hasOne(CustomerBuy::class,'customer_id');
    }
    public function customer_balance(){
        return $this->hasOne(CustomerBalance::class,'customer_id');
    }
  // Trong model User hoặc Customers (tùy vào tên model bạn đang sử dụng)
public function favorites()
{
    return $this->belongsToMany(Movie::class, 'favorites', 'customer_id', 'movie_id');
}

}

