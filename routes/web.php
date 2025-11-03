<?php
use App\Http\Controllers\NotificationController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\IndexController;
use App\Http\Controllers\HomeController;
// admin controller
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\GenreController;
use App\Http\Controllers\CountryController;
use App\Http\Controllers\MovieController;
use App\Http\Controllers\EpisodeController;
use App\Http\Controllers\CustomerPackageController;
use App\Http\Controllers\CustomerController;
use App\Http\Controllers\FavoriteController;
use App\Http\Controllers\bookingController;
use App\Http\Controllers\RoomController;
use App\Http\Controllers\TicketController;
use App\Http\Controllers\CommentController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/
//Trang chính index vào hàm home
Route::post('/notification/mark-as-read', [NotificationController::class, 'markAsRead'])->name('notification.markAsRead');
Route::get('/', [IndexController::class, 'home'])->name('homepage');
Route::get('/danh-muc/{slug}', [IndexController::class, 'category'])->name('category');
Route::get('/the-loai/{slug}', [IndexController::class, 'genre'])->name('genre');
Route::get('/quoc-gia/{slug}', [IndexController::class, 'country'])->name('country');

Route::get('/phim/{slug}', [IndexController::class, 'movie'])->name('movie');
Route::get('/xem-trailer/{slug}', [MovieController::class, 'watchTrailer'])->name('watch_trailer');
Route::get('/xem-phim/{slug}/{tap}', [IndexController::class, 'watch']);
Route::get('/so-tap', [IndexController::class, 'episode'])->name('so-tap');
Route::get('/nam/{year}', [IndexController::class,'year']);
Route::get('/tag/{tag}', [IndexController::class,'tag']);


Route::get('/pricing-plan', [IndexController::class,'pricing_plan'])->name('pricing-plan');
Route::get('/customer-login', [IndexController::class,'customer_login'])->name('customer-login');
Route::get('/customer-register', [IndexController::class,'customer_register'])->name('customer-register');
Route::get('/customer-info', [IndexController::class,'customer_info'])->name('customer-info');
Route::get('/logout-customer', [IndexController::class,'logout_customer'])->name('logout-customer');

Route::post('/insert-customer', [IndexController::class,'insert_customer'])->name('insert-customer');
Route::post('/login-customer', [IndexController::class,'login_customer'])->name('login-customer');
Route::post('/buy-package', [IndexController::class,'buy_package'])->name('buy-package');
Route::get('/change-package/{id}', [IndexController::class,'change_package'])->name('change-package');
Route::get('/nap-the', [IndexController::class,'nap_the'])->name('nap-the');
Route::post('/nap-the-cao', [IndexController::class,'nap_the_cao'])->name('nap-the-cao');
Route::get('/xem-nap-the', [IndexController::class,'xem_nap_the'])->name('xem-nap-the');

Route::get('/edit-customer/{id}', [CustomerController::class,'edit_customer'])->name('edit-customer');
Route::post('/update-customer/{id}', [CustomerController::class,'update_customer'])->name('update-customer');

Auth::routes();

Route::get('/home', [HomeController::class, 'index'])->name('home');

// admin route
Route::resource('/category', CategoryController::class);
Route::post('resorting', [CategoryController::class,'resorting'])->name('resorting');


Route::resource('/genre', GenreController::class);
Route::resource('/country', CountryController::class);
Route::resource('/customer', CustomerController::class);
// thêm tập phim
Route::resource('/episode', EpisodeController::class);
Route::resource('/customer_package', CustomerPackageController::class);
Route::get('select-movie', [EpisodeController::class,'select_movie'])->name('select-movie');

Route::resource('/movie', MovieController::class);
Route::get('/update-year-phim', [MovieController::class,'update_year']);
Route::get('/update-season-phim', [MovieController::class,'update_season']);

// login
Route::get('/add-customer', [IndexController::class, 'add_customer'])->name('sign-up');
// Route::get('/add-customer', [IndexController::class, 'add_customer'])->name('sign-up');
Route::resource('/notification', NotificationController::class);

// Route để hiển thị form đặt vé
Route::get('/datve/{id}', [IndexController::class, 'showMovieBookingForm'])->name('booking');

// Route để lưu thông tin đặt vé
Route::post('/datve/{id}', [IndexController::class, 'storeMovieBooking'])->name('datve.store');

  
Route::post('/update-avatar', [IndexController::class, 'updateAvatar'])->name('update.avatar');
Route::post('/comments', [CommentController::class, 'store'])->name('comments.store');
Route::delete('/comments/{id}', [CommentController::class, 'destroy'])->name('comments.destroy');
Route::get('/comments', [CommentController::class, 'index'])->name('comment.index');
// Route xóa bình luận
Route::delete('/comment/{id}', [CommentController::class, 'destroy'])->name('comment.destroy');

// Ticket routes
Route::get('/tickets', [TicketController::class, 'index'])->name('tickets.index');
Route::get('/tickets/show/{id}', [TicketController::class, 'show'])->name('tickets.show');
Route::delete('/tickets/destroy/{id}', [TicketController::class, 'destroy'])->name('tickets.destroy');


// Room routes
Route::get('/rooms/create', [RoomController::class, 'create'])->name('rooms.create');
Route::post('/rooms/store', [RoomController::class, 'store'])->name('rooms.store');
Route::put('/rooms/update/{id}', [RoomController::class, 'update'])->name('rooms.update');

Route::delete('/rooms/destroy/{id}', [RoomController::class, 'destroy'])->name('rooms.destroy');
Route::get('/rooms/{id}/edit', [RoomController::class, 'edit'])->name('rooms.edit');



//Bảo mật trang admin
Route::group(['middleware' => 'auth'], function () {
    // Category routes
    Route::get('/category/create', [CategoryController::class, 'create'])->name('category.create');
    Route::post('/category/store', [CategoryController::class, 'store'])->name('category.store');
    Route::put('/category/update/{id}', [CategoryController::class, 'update'])->name('category.update');

    // Genre routes
    Route::get('/genre/create', [GenreController::class, 'create'])->name('genre.create');
    Route::post('/genre/store', [GenreController::class, 'store'])->name('genre.store');
    Route::put('/genre/update/{id}', [GenreController::class, 'update'])->name('genre.update');

    // Country routes
    Route::get('/country/create', [CountryController::class, 'create'])->name('country.create');
    Route::post('/country/store', [CountryController::class, 'store'])->name('country.store');
    Route::put('/country/update/{id}', [CountryController::class, 'update'])->name('country.update');

    // Movie routes
    Route::get('/movie/create', [MovieController::class, 'create'])->name('movie.create');
    Route::post('/movie/store', [MovieController::class, 'store'])->name('movie.store');
    Route::put('/movie/update/{id}', [MovieController::class, 'update'])->name('movie.update');

    // Episode routes
    Route::get('/episode/create', [EpisodeController::class, 'create'])->name('episode.create');
    Route::post('/episode/store', [EpisodeController::class, 'store'])->name('episode.store');
    Route::put('/episode/update/{id}', [EpisodeController::class, 'update'])->name('episode.update');

    // Customer Package routes
    Route::get('/customer_package/create', [CustomerPackageController::class, 'create'])->name('customer_package.create');
    Route::post('/customer_package/store', [CustomerPackageController::class, 'store'])->name('customer_package.store');
    Route::put('/customer_package/update/{id}', [CustomerPackageController::class, 'update'])->name('customer_package.update');

    // Customer routes
    Route::get('/customer/create', [CustomerController::class, 'create'])->name('customer.create');
    Route::post('/customer/store', [CustomerController::class, 'store'])->name('customer.store');
    Route::put('/customer/update/{id}', [CustomerController::class, 'update'])->name('customer.update');



    
    // Notification routes
    Route::resource('/notification', NotificationController::class);


    

});