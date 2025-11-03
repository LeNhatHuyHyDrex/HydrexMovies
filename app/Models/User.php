<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Support\Facades\Hash;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'email_verified_at' => 'datetime',
    ];
      
    public function isMatchingAdminAccount()
{
    $customer = \DB::table('customers')
        ->where('name', $this->name)
        ->where('email', $this->email)
        ->first();

    if ($customer) {
        // In ra mật khẩu từ bảng customers và bảng users để kiểm tra
        logger("Customer password: " . $customer->password);
        logger("User password: " . $this->password);

        // Kiểm tra mật khẩu khớp
        return Hash::check($customer->password, $this->password);
    }

    logger("Không tìm thấy khách hàng khớp");
    return false;
}

public function customerBalance()
{
    return $this->hasOne(CustomerBalance::class, 'customer_id', 'id');
}


}
