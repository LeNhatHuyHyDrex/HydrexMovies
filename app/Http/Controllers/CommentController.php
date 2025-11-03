<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\CustomerComment;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\Http;
use App\Models\Movie;
use App\Models\Customers;

class CommentController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'movie_id' => 'required|exists:movies,id',
            'content' => 'required|string|max:1000',
        ]);
    
        $customerId = Session::get('customer_id');
        if (!$customerId) {
            return response()->json(['success' => false, 'message' => 'Bạn cần đăng nhập để bình luận.']);
        }
    
        $customer = Customers::find($customerId);
        if (!$customer) {
            return response()->json(['success' => false, 'message' => 'Không tìm thấy người dùng.']);
        }
    
        $sentiment = null;
        try {
            $response = Http::post('http://127.0.0.1:5000/predict', [
                'text' => $request->content,
            ]);
            $sentimentText = $response->json()['sentiment'] ?? null;
            $sentiment = $sentimentText === 'Positive' ? 1 : ($sentimentText === 'Negative' ? 0 : null);
        } catch (\Exception $e) {}
    
        // Tạo bình luận mới
        $comment = CustomerComment::create([
            'customer_id' => $customer->id,
            'movie_id' => $request->movie_id,
            'content' => $request->content,
            'sentiment' => $sentiment,
        ]);
    
        // Cập nhật lại tỷ lệ tích cực cho phim
        $movie = Movie::find($request->movie_id);
        $positivePercentage = $movie->calculatePositivePercentage();
        $movie->positive = $positivePercentage;
        $movie->save();
    
        // HTML của bình luận mới để trả về cho AJAX
        $html = '
            <div style="background-color: #3a0000; color: white; padding: 15px; border-radius: 10px; margin-bottom: 15px; display: flex; gap: 15px; box-shadow: 0 0 10px white;">
                <img 
                    src="' . ($comment->customer->avatar ? asset('uploads/avatar/' . $comment->customer->avatar) : asset('images/user/user.jpg')) . '" 
                    alt="avatar" 
                    style="width: 50px; height: 50px; border-radius: 50%; object-fit: cover;">
                <div>
                    <div style="font-weight: bold; color: #ff4b4b;">' . e($comment->customer->name) . '</div>
                    <div style="margin: 5px 0;">' . e($comment->content) . '</div>
                    <div style="font-size: 12px; color: #aaa;">' . $comment->updated_at->format('d/m/Y H:i') . '</div>
                </div>
            </div>
        ';
    
        return response()->json(['success' => true, 'html' => $html]);
    }
    
// CommentController.php
public function destroy($id)
{
    $comment = CustomerComment::find($id);

    if ($comment) {
        $movieId = $comment->movie_id; // Lấy ID phim của bình luận
        $comment->delete(); // Xóa bình luận

        // Cập nhật lại tỷ lệ tích cực cho phim
        $movie = Movie::find($movieId);
        $positivePercentage = $movie->calculatePositivePercentage();
        $movie->positive = $positivePercentage;
        $movie->save();

        return response()->json(['success' => true]); // Trả về JSON cho AJAX
    }

    return response()->json(['success' => false, 'message' => 'Bình luận không tồn tại']); // Trả về JSON lỗi
}


public function index()
{
    $list_movie = Movie::with(['comments.customer'])->orderBy('id', 'desc')->get();


    return view('admincp.comment.index', compact('list_movie'));
}

}
