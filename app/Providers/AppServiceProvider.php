<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\View;
use App\Models\Notification;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        // Sử dụng view composer để truyền dữ liệu thông báo tới tất cả các view
        View::composer('*', function ($view) {
            $notifications = Notification::all();
            $unreadNotifications = Notification::where('is_read', false)->count();
            $view->with('notifications', $notifications);
            $view->with('unreadNotifications', $unreadNotifications);
        });
    }
}