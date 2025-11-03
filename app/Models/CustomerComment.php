<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CustomerComment extends Model
{
    protected $table = 'customer_comments'; // ✅ Tên bảng chính xác
    protected $fillable = ['customer_id', 'movie_id', 'content', 'sentiment'];
    public $timestamps = true;

    public function customer()
    {
        return $this->belongsTo(Customers::class, 'customer_id');
    }

    public function movie()
    {
        return $this->belongsTo(Movie::class, 'movie_id');
    }
    
}
