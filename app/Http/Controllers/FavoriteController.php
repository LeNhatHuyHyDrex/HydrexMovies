<?php

namespace App\Http\Controllers;

use App\Models\Movie;
use App\Models\Favorite;  // Đảm bảo rằng bạn đã import model Favorite
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Session;
use Auth;

class FavoriteController extends Controller
{
    // Thêm vào yêu thích
    public function addToFavorites(Request $request)
{
    $request->validate([
        'movie_id' => 'required|exists:movies,id',
        'customer_id' => 'required|exists:customers,id',
    ]);

    $favorite = new Favorite();
    $favorite->movie_id = $request->movie_id;
    $favorite->customer_id = $request->customer_id;
    $favorite->save();

    return response()->json(['message' => 'Đã thêm vào yêu thích'], 200);
}

    // Xóa khỏi yêu thích
    public function removeFromFavorites(Request $request)
    {
        $request->validate([
            'movie_id' => 'required|exists:movies,id',
            'customer_id' => 'required|exists:customers,id',
        ]);

        // Tìm và xóa yêu thích
        $favorite = Favorite::where('movie_id', $request->movie_id)
                            ->where('customer_id', $request->customer_id)
                            ->first();

        if ($favorite) {
            $favorite->delete();
            return response()->json(['message' => 'Đã xóa khỏi yêu thích'], 200);
        }

        return response()->json(['message' => 'Không tìm thấy yêu thích'], 404);
    }
}