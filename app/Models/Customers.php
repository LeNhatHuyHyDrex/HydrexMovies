<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Customers extends Model
{
    use HasFactory;

    public $timestamps = false;
    protected $table = 'customers';
    protected $guarded = []; 
    protected $fillable = [
        'name',
        'email',
        'password',
        'date_created',
        'status'
    ];

    // Quan hệ với CustomerBuy (Giả sử mỗi khách hàng chỉ có 1 gói mua)
    public function customer_buy()
    {
        return $this->hasOne(CustomerBuy::class, 'customer_id');
    }

    // Quan hệ với CustomerBalance (Giả sử mỗi khách hàng chỉ có 1 balance)
    public function customer_balance()
    {
        return $this->hasOne(CustomerBalance::class, 'customer_id');
    }

    // Quan hệ với Movie thông qua bảng favorites (Khách hàng có thể có nhiều phim yêu thích)
    public function favorites()
    {
        return $this->belongsToMany(Movie::class, 'favorites', 'customer_id', 'movie_id');
    }

    // Quan hệ với CustomerRoom (Một khách hàng có thể đặt nhiều vé)
    public function tickets()
    {
        return $this->hasMany(CustomerRoom::class, 'customer_id');
    }

    // Quan hệ với CustomerRoom (Nếu bạn muốn dùng tên khác cho quan hệ)
    public function customerRooms()
    {
        return $this->hasMany(CustomerRoom::class, 'customer_id');
    }
public function customer()
{
    return $this->belongsTo(Customer::class);
}

    // Ví dụ quan hệ với các bản ghi khác (nếu có) có thể tiếp tục thêm
}

