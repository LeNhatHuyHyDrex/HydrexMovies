<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Episode;

class Movie extends Model
{
    public $timestamps = false;
    use HasFactory;
    public function category(){
        return $this->belongsTo(Category::class,'category_id');
    }
    public function country(){
        return $this->belongsTo(Country::class,'country_id');
    }
    public function genre(){
        return $this->belongsTo(Genre::class,'genre_id');
    }
    public function movie_genre(){
        return $this->belongsToMany(Genre::class,'movie_genre','movie_id','genre_id');
    }
    public function episode()
    {
        return $this->hasMany(Episode::class);
    }
    public function customer_package()
    {
        return $this->belongsTo(CustomerPackage::class,'package_id');
    }
    public function episodes()
    {
        return $this->hasMany(Episode::class);
    }
    public function tickets()
{
    return $this->hasMany(CustomerRoom::class);
}
public function customerRooms()
{
    return $this->hasMany(CustomerRoom::class, 'movie_id');
}
public function comments()
{
    return $this->hasMany(CustomerComment::class, 'movie_id');
}
public function calculatePositivePercentage()
{
    $totalComments = $this->comments->count();
    $positiveComments = $this->comments->where('sentiment', 1)->count();

    if ($totalComments > 0) {
        return ($positiveComments / $totalComments) * 100;
    }

    return 0; 
}


    
}
