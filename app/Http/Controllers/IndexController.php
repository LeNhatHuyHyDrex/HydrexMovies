<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Category;
use App\Models\Genre;
use App\Models\Country;
use App\Models\Movie;
use App\Models\Episode;
use App\Models\Movie_Genre;
use App\Models\CustomerPackage;
use App\Models\Customers;
use App\Models\CustomerBuy;
use App\Models\CustomerBalance;
use App\Models\Napthe;
use App\Models\Favorite;
use Carbon\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Redirect;
use Illuminate\Support\Facades\Session;
use App\Models\Room;
use App\Models\RoomTime;
use App\Models\CustomerRoom;
use Illuminate\Support\Facades\Auth; // Thêm dòng này nếu cần
use Illuminate\Support\Facades\Log; // Thêm dòng này
use App\Models\CustomerComment;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;

class IndexController extends Controller
{
    public function xem_nap_the(){
        $napthe = Napthe::with('customer')->orderBy('id','DESC')->get();
        return view('admincp.customer.napthe',compact('napthe'));
    }
    public function nap_the_cao(){
        if (isset($_POST['submit'])) {
            if (!isset($_POST['telco']) || !isset($_POST['amount']) || !isset($_POST['serial']) || !isset($_POST['code'])) {
                $err = 'Bạn cần nhập đầy đủ thông tin';
            } else {
        
                $request_id = rand(100000000, 999999999);  //Mã đơn hàng của bạn
                $command = 'charging';  // Nap the
               
                
                $partner_id = env('PARTNER_ID');
                $partner_key = env('PARTNER_KEY');
                $url = env('API_URL');


                $dataPost = array();
                $dataPost['request_id'] = $request_id;
                $dataPost['code'] = $_POST['code'];
                $dataPost['partner_id'] = $partner_id;
                $dataPost['serial'] = $_POST['serial'];
                $dataPost['telco'] = $_POST['telco'];
                $dataPost['command'] = $command;
                ksort($dataPost);
                $sign = $partner_key;
                foreach ($dataPost as $item) {
                    $sign .= $item;
                }
                
                $mysign = md5($sign);
        
                $dataPost['amount'] = $_POST['amount'];
                $dataPost['sign'] = $mysign;
        
                $data = http_build_query($dataPost);
                $ch = curl_init();
                curl_setopt($ch, CURLOPT_URL, $url);
                curl_setopt($ch, CURLOPT_POST, 1);
                curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
                $actual_link = (isset($_SERVER['HTTPS']) ? "https" : "http") . "://$_SERVER[HTTP_HOST]$_SERVER[REQUEST_URI]";
                curl_setopt($ch, CURLOPT_REFERER, $actual_link);
                curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
                $result = curl_exec($ch);
                curl_close($ch);
        
                $obj = json_decode($result);
        
                if ($obj->status == 99) {
                    //Gửi thẻ thành công, đợi duyệt.
                    echo '<pre>';
                    print_r($obj);
                    echo '</pre>';
                    $napthe = new Napthe();
                    $napthe->request_id = $request_id;
                    $napthe->code = $_POST['code'];
                    $napthe->partner_id = $partner_id;
                    $napthe->serial = $_POST['serial'];
                    $napthe->telco = $_POST['telco'];
                    $napthe->command = $command;
                    $napthe->customer_id = Session::get('customer_id');
                    $napthe->amount =  $_POST['amount'];
                    $napthe->save();
                    session()->flash('message', 'Gửi thẻ thành công, đợi duyệt.');
                    return redirect()->route('nap-the');

                } elseif ($obj->status == 1) {
                    //Thành công
                    echo '<pre>';
                    print_r($obj);
                    echo '</pre>';
                    $napthe = new Napthe();
                    $napthe->request_id = $request_id;
                    $napthe->code = $_POST['code'];
                    $napthe->partner_id = $partner_id;
                    $napthe->serial = $_POST['serial'];
                    $napthe->telco = $_POST['telco'];
                    $napthe->command = $command;
                    $napthe->customer_id = Session::get('customer_id');
                    $napthe->amount =  $_POST['amount'];
                    $napthe->save();
                    session()->flash('message', 'Gửi thẻ thành công, đợi duyệt.');
                    return redirect()->route('nap-the');
                } elseif ($obj->status == 2) {
                    //Thành công nhưng sai mệnh giá
                    echo '<pre>';
                    print_r($obj);
                    echo '</pre>';
                    $napthe = new Napthe();
                    $napthe->request_id = $request_id;
                    $napthe->code = $_POST['code'];
                    $napthe->partner_id = $partner_id;
                    $napthe->serial = $_POST['serial'];
                    $napthe->telco = $_POST['telco'];
                    $napthe->command = $command;
                    $napthe->customer_id = Session::get('customer_id');
                    $napthe->amount =  $_POST['amount'];
                    $napthe->save();
                    session()->flash('message', 'Sai mệnh giá,vui lòng nạp lại');
                    return redirect()->route('nap-the');
                } elseif ($obj->status == 3) {
                    //Thẻ lỗi
                    echo '<pre>';
                    print_r($obj);
                    echo '</pre>';
                    $napthe = new Napthe();
                    $napthe->request_id = $request_id;
                    $napthe->code = $_POST['code'];
                    $napthe->partner_id = $partner_id;
                    $napthe->serial = $_POST['serial'];
                    $napthe->telco = $_POST['telco'];
                    $napthe->command = $command;
                    $napthe->customer_id = Session::get('customer_id');
                    $napthe->amount =  $_POST['amount'];
                    $napthe->save();
                    session()->flash('message', 'Thẻ đã nạp rồi,vui lòng nạp thẻ khác');
                    return redirect()->route('nap-the');
                } elseif ($obj->status == 4) {
                    //Bảo trì
                    echo '<pre>';
                    print_r($obj);
                    echo '</pre>';
                    
                } else {
                    //Lỗi
                    echo '<pre>';
                    print_r($obj);
                    echo '</pre>';
                }
        
        
            }
            session()->flash('message', 'Lỗi trong quá trình nạp thẻ.Vui lòng thử lại');
            return redirect()->route('nap-the');
        }
    }
    public function nap_the(){
         // phimhot - slider
         $phimhot = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')->get();
         // phim hot - sidebar
         $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
         // phim hot - trailer
         $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
 
         $category = Category::orderBy('id','DESC')->where('status',1)->get();
         $genre = Genre::orderBy('id','DESC')->get();
         $country = Country::orderBy('id','DESC')->get();
         return view('pages.napthe', compact('category', 'genre', 'country', 'phimhot', 'phimhot_sidebar', 'phimhot_trailer'));
    }
    public function change_package($id)
    {
        $customer_id = Session::get('customer_id');
        
        if (!$customer_id) {
            session()->flash('message', 'Không tìm thấy ID khách hàng trong session.');
            return redirect()->route('pricing-plan');
        }
    
        $customer = Customers::find($customer_id);
        
        if (!$customer) {
            session()->flash('message', 'Không tìm thấy khách hàng.');
            return redirect()->route('pricing-plan');
        }
    
        $new_package = CustomerPackage::find($id);
        
        if (!$new_package) {
            session()->flash('message', 'Không tìm thấy gói phim.');
            return redirect()->route('pricing-plan');
        }
    
        $customer_balance = $customer->customer_balance;
    
        if (!$customer_balance) {
            session()->flash('message', 'Không tìm thấy số dư của khách hàng.');
            return redirect()->route('pricing-plan');
        }
    
        // Debugging: Check customer balance and package price
        
    
        if ($customer_balance->balance >= $new_package->price) {
            // Trừ tiền từ số dư hiện tại của khách hàng
            $customer_balance->balance -= $new_package->price;
            $customer_balance->save();
    
            // Cập nhật gói mới cho khách hàng
            $customer_buy = CustomerBuy::where('customer_id', $customer_id)->first();
            
            if (!$customer_buy) {
                session()->flash('message', 'Không tìm thấy thông tin mua gói của khách hàng.');
                return redirect()->route('pricing-plan');
            }
    
            $customer_buy->package_id = $id;
            $customer_buy->save();
    
            // Cập nhật lại session
            Session::put('customer_balance', $customer_balance->balance);
            Session::put('package_name', $new_package->name);
    
            session()->flash('message', 'Thay gói thành công, đăng nhập lại để xem phim.');
            return redirect()->route('customer-login');
        } else {
            session()->flash('message', 'Số dư không đủ, vui lòng nạp thêm.');
            return redirect()->route('pricing-plan');
        }
    }

    public function buy_package(Request $request){
        $data = $request->all();
        if(Session::get('customer_balance')>$data['package_price']){
            $check_package  = CustomerBuy::where('customer_id',Session::get('customer_id'))->first();
        
            if($check_package){
                $customer->package_id = $data['package_id'];
                session()->flash('message', 'Bạn đã mua gói,vui lòng gia hạn hoặc gia hạn gói');
            }else{
                $customer = new CustomerBuy();
                $customer->customer_id = Session::get('customer_id');
                $customer->package_id = $data['package_id'];
                $customer->date_created = Carbon::now('Asia/Ho_Chi_Minh');
                $customer->date_expired = Carbon::now('Asia/Ho_Chi_Minh')->addDays(30);
                $customer->status = 1;
                $customer->save();
                session()->flash('message', 'Mua gói thành công. Mời bạn xem phim');
            }
        }else{
            session()->flash('message', 'Số dư không đủ,vui lòng nạp thêm.');
        }
        return redirect()->route('pricing-plan');

    }
    public function logout_customer(){
        Session::forget('customer_id');
        Session::forget('customer_name');
        Session::forget('customer_email');
        Session::forget('package_name');
        Session::forget('customer_balance');
        
        session()->flash('message', 'Đăng xuất thành công.');
        return redirect()->route('customer-login');
    }
    public function login_customer(Request $request){
        $data = $request->all();
        $customer = Customers::with('customer_buy','customer_balance')->where('email',$data['email'])->where('password',md5($data['password']))->where('status',1)->first();
        //dd($customer);
        if($customer){
            Session::put('customer_id',$customer->id);
            Session::put('customer_name',$customer->name);
            Session::put('customer_email',$customer->email);
            Session::put('customer_balance',$customer->customer_balance->balance);
            $check_package  = CustomerBuy::where('customer_id',Session::get('customer_id'))->first();
            if(!$check_package){
                $customer_buy = new CustomerBuy();
                $customer_buy->customer_id = $customer->id;
                $customer_buy->package_id = 0;
                $customer_buy->date_created = Carbon::now('Asia/Ho_Chi_Minh');
                $customer_buy->date_expired = Carbon::now('Asia/Ho_Chi_Minh')->addDays(30);
                $customer_buy->status = 1;
                $customer_buy->save();
                Session::put('package_id',$customer_buy->package_id);
                if($customer_buy->package_id==0){
                    Session::put('package_name','Chưa mua gói');
                }
            }else{
                Session::put('package_id',$check_package->package_id);
                
             $package = CustomerPackage::find($check_package->package_id);
                Session::put('package_name',$package->title);
                
               
            }
            session()->flash('message', 'Đăng nhập thành công.');
            return redirect()->route('pricing-plan');
        }else{
            session()->flash('message', 'Đăng nhập thất bại,tài khoản và mật khẩu bị sai hoặc bị khóa tài khoản.');
            return redirect()->back();
        }
    }
    public function insert_customer(Request $request){
        $data = $request->all();
        $password = md5($data['password']);
        $customer = new Customers();
        $customer->name = $data['name'];
        $customer->email = $data['email'];
        $customer->password = $password;
        $customer->date_created = Carbon::now('Asia/Ho_Chi_Minh');
        $customer->status = 1;
        $customer->save();
        $customer_balance = new CustomerBalance();
        $customer_balance->balance = 0;
        $customer_balance->date_created = Carbon::now('Asia/Ho_Chi_Minh');
        $customer_balance->customer_id = $customer->id;
        $customer_balance->save();
        session()->flash('message', 'Đăng ký thành công,làm ơn đăng nhập.');
        return redirect()->route('customer-login');

    }
    public function customer_login(){
        
        // phimhot - slider
        $phimhot = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2) ->orderby(DB::raw('RAND()'))-> take('5')->get();
        // phim hot - sidebar
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        // phim hot - trailer
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();

        $category = Category::orderBy('id','DESC')->where('status',1)->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();

       
        return view('pages.customer_login', compact('category', 'genre', 'country',  'phimhot', 'phimhot_sidebar', 'phimhot_trailer'));
    }
    public function customer_register(){
         // phimhot - slider
         $phimhot = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2) ->orderby(DB::raw('RAND()'))-> take('5')->get();
         // phim hot - sidebar
         $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
         // phim hot - trailer
         $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
 
         $category = Category::orderBy('id','DESC')->where('status',1)->get();
         $genre = Genre::orderBy('id','DESC')->get();
         $country = Country::orderBy('id','DESC')->get();
 
        
         return view('pages.customer_register', compact('category', 'genre', 'country',  'phimhot', 'phimhot_sidebar', 'phimhot_trailer'));
    }
    public function customer_info(){
         // Lấy ID của khách hàng hiện tại
         $customerId = Session::get('customer_id');



        
         // phimhot - slider
         $phimhot = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2) ->orderby(DB::raw('RAND()'))-> take('5')->get();
         // phim hot - sidebar
         $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
         // phim hot - trailer
         $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
 
         $category = Category::orderBy('id','DESC')->where('status',1)->get();
         $genre = Genre::orderBy('id','DESC')->get();
         $country = Country::orderBy('id','DESC')->get();
         $tickets = CustomerRoom::where('customer_id', $customerId)->with(['movie', 'room'])->get();
        
         return view('pages.customer_info', compact('category', 'genre', 'country',  'phimhot', 'phimhot_sidebar', 'phimhot_trailer','tickets'));
    }
    public function pricing_plan(){
         // phimhot - slider
         $phimhot = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2) ->orderby(DB::raw('RAND()'))-> take('5')->get();
        
         // phim hot - sidebar
         $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
         // phim hot - trailer
         $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
 
         $category = Category::orderBy('id','DESC')->where('status',1)->get();
         $genre = Genre::orderBy('id','DESC')->get();
         $country = Country::orderBy('id','DESC')->get();
 
         $list = CustomerPackage::orderBy('id','DESC')->where('status',1)->get();
         return view('pages.pricing_plan', compact('category', 'genre', 'country', 'list', 'phimhot', 'phimhot_sidebar', 'phimhot_trailer'));
    }
    public function home(){
        // phimhot - slider
        $phimhot = Movie::where('phim_hot', 1)->where('status', 1)->where('movie_recommend', 0)->where('resolution', '!=', 2)
            ->orderby(DB::raw('RAND()'))->take(5)->get();
        
        // phim hot - sidebar
        $phimhot_sidebar = Movie::where('phim_hot', 1)->where('status', 1)->where('movie_recommend', 0)
            ->orderBy('ngaycapnhat', 'DESC')->take(5)->get();
        
        // phim hot - trailer
        $phimhot_trailer = Movie::where('resolution', 2)->where('status', 1)->where('movie_recommend', 0)
            ->orderBy('ngaycapnhat', 'DESC')->take(5)->get();
        
        // phim recommend
        $movie_recommend = Movie::where('movie_recommend', 1)->where('status', 1)->orderBy('ngaycapnhat', 'DESC')->take(5)->get();
        
        // category, genre, country
        $category = Category::orderBy('id', 'DESC')->where('status', 1)->get();
        $genre = Genre::orderBy('id', 'DESC')->get();
        $country = Country::orderBy('id', 'DESC')->get();
    
        // category home
        $category_home = Category::with(['movie' => function ($query) {
            $query->where('movie_recommend', 0);
        }])
            ->where('status', 1)
            ->orderBy('id', 'ASC')
            ->get();
        
        // imdb top 10
        $imdb = Movie::select('id', 'imdb_rating')->get(); 
        $top_imdb = Movie::orderBy('imdb_rating', 'desc')->where('movie_recommend', 0)->limit(10)->get();
    
        // phim hot random
        $phim_hot_random = Movie::where('phim_hot', 1)
            ->where('status', 1)
            ->where('movie_recommend', 0)
            ->orderBy(DB::raw('RAND()'))
            ->take(1)
            ->get();
        
        // Lọc top 10 phim theo điểm positive, ưu tiên thời gian cập nhật gần nhất nếu bằng nhau
        $top_positive_movies = Movie::orderByDesc('positive') // Sắp xếp theo điểm positive cao nhất
            ->orderByDesc('ngaycapnhat') // Nếu điểm bằng nhau thì sắp xếp theo ngày cập nhật gần nhất
            ->take(10)
            ->get();
    
        return view('pages.home', compact('category', 'genre', 'country', 'category_home', 'phimhot', 'phimhot_sidebar', 'phimhot_trailer', 'movie_recommend', 'imdb', 'top_imdb', 'phim_hot_random', 'top_positive_movies'));
    }
    
    public function category($slug){
        
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
       
        $movie_recommend = Movie::where('movie_recommend',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();

        $category = Category::orderBy('id','DESC')->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();

        $cate_slug = Category::where('slug',$slug)->first(); 
        $phimhot =Movie::where('category_id',$cate_slug->id)->where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2)->orderBy('ngaycapnhat','DESC')->get();
        $movie = Movie::where('category_id',$cate_slug->id)->where('movie_recommend',0)->orderBy('ngaycapnhat','DESC')->paginate(40); 
        $imdb = Movie::select('id', 'imdb_rating')->get();
        
        return view('pages.category', compact('category', 'genre', 'country', 'cate_slug', 'movie', 'phimhot_sidebar','phimhot','movie_recommend','phimhot_trailer','imdb'));
    }
    public function year($year){
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
        $movie_recommend = Movie::where('movie_recommend',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
       
        $category = Category::orderBy('id','DESC')->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();

        $year = $year; 
        $phimhot =Movie::where('year',$year)->where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2)->orderBy('ngaycapnhat','DESC')->get();
        $movie = Movie::where('year',$year)->orderBy('ngaycapnhat','DESC')->paginate(40); 
        $imdb = Movie::select('id', 'imdb_rating')->get();
        return view('pages.year', compact('category', 'genre', 'country', 'year', 'movie', 'phimhot_sidebar','phimhot','movie_recommend','phimhot_trailer','imdb'));
    }
    public function tag($tag){
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        $phimhot = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2)->orderBy('ngaycapnhat','DESC')->get();
        $movie_recommend = Movie::where('movie_recommend',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        $category = Category::orderBy('id','DESC')->get();
        $category = Category::orderBy('id','DESC')->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();
        $imdb = Movie::select('id', 'imdb_rating')->get();
        $tag = $tag; 
        $movie = Movie::where('tags','LIKE', '%'.$tag.'%' )->orderBy('ngaycapnhat','DESC')->paginate(40); 
        $phimhot_tags = Movie::where('tags', 'LIKE', '%' . $tag . '%')  
        ->where('phim_hot', 1)                   
        ->where('status', 1)                      
        ->where('movie_recommend', 0)             
        ->where('resolution', '!=', 2)           
        ->orderBy('ngaycapnhat', 'DESC')           
        ->take(6)                                   
        ->get();
        return view('pages.tag', compact('category', 'genre', 'country', 'tag', 'movie', 'phimhot_sidebar','phimhot','movie_recommend','phimhot_trailer','imdb','phimhot_tags'));
    }
    public function genre($slug){
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        
        $category = Category::orderBy('id','DESC')->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();
        $movie_recommend = Movie::where('movie_recommend',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        $genre_slug = Genre::where('slug',$slug)->first(); 
        
        // nhiều thể loại
        $movie_genre = Movie_Genre::where('genre_id', $genre_slug->id)->get();
        $many_genre = [];
        foreach($movie_genre as $key => $movi){
            $many_genre[] = $movi->movie_id;
        }
        $phimhot = Movie::whereIn('id', $many_genre)->where('phim_hot', 1)->where('status', 1)->where('movie_recommend', 0)->where('resolution', '!=', 2)->orderBy('ngaycapnhat', 'DESC')->get();
        $imdb = Movie::select('id', 'imdb_rating')->get();
        $movie = Movie::whereIn('id',$many_genre)->where('status', 1)->where('movie_recommend',0)->orderBy('ngaycapnhat','DESC')->paginate(40); 
        return view('pages.genre', compact('category', 'genre', 'country', 'genre_slug', 'movie', 'phimhot_sidebar','phimhot','movie_recommend','phimhot_trailer','imdb'));
    }
    public function country($slug){
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
        $movie_recommend = Movie::where('movie_recommend',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->orderBy('ngaycapnhat','DESC')-> take('5')->get();
       
        $category = Category::orderBy('id','DESC')->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();

        $country_slug = Country::where('slug',$slug)->first(); 
        $phimhot =  Movie::where('country_id',$country_slug->id)->where('phim_hot',1)->where('status',1)->where('movie_recommend',0)->where('resolution', '!=', 2)->orderBy('ngaycapnhat','DESC')->get();
        $movie = Movie::where('country_id',$country_slug->id)->where('movie_recommend',0)->orderBy('ngaycapnhat','DESC')->paginate(40); 
        $imdb = Movie::select('id', 'imdb_rating')->get();
        return view('pages.country', compact('category', 'genre', 'country', 'country_slug', 'movie', 'phimhot_sidebar','phimhot','movie_recommend','phimhot_trailer','imdb'));
    }
    public function movie($slug)
    {
        // Lấy phim theo slug
        $movie = Movie::with('category','genre','country')->where('slug',$slug)->where('status',1)->first(); 
        // Sidebar
        $phimhot_sidebar = Movie::where('phim_hot', 1)
            ->where('status', 1)
            ->where('movie_recommend', 0)
            ->orderBy('ngaycapnhat', 'DESC')
            ->take(5)
            ->get();
    
        $phimhot_trailer = Movie::where('resolution', 2)
            ->where('status', 1)
            ->orderBy('ngaycapnhat', 'DESC')
            ->take(3)
            ->get();
    
        // Danh mục
        $category = Category::orderBy('id', 'DESC')->get();
        $genre = Genre::orderBy('id', 'DESC')->get();
        $country = Country::orderBy('id', 'DESC')->get();
    
        // Tập đầu tiên
        $episode_tapdau = Episode::with('movie')
            ->where('movie_id', $movie->id)
            ->orderBy('episode', 'ASC')
            ->take(1)
            ->first();
    
        // Tập mới nhất
        $episode = Episode::with('movie')
            ->where('movie_id', $movie->id)
            ->orderBy('updated_at', 'DESC')
            ->take(4)
            ->get();
    
        // Số tập hiện có
        $episode_current_list_count = Episode::where('movie_id', $movie->id)->count();
    
        // IMDb
        $imdb = Movie::select('id', 'imdb_rating')->get();
    
        // Phim liên quan theo thể loại
        $many_genre = [];
        if ($movie->genre) {
            $movie_genre = Movie_Genre::where('genre_id', $movie->genre->id)->get();
            $many_genre = $movie_genre->pluck('movie_id')->toArray();
        }
    
        $related = Movie::with('category', 'genre', 'country', 'movie_genre')
            ->where('movie_recommend', 0)
            ->where('status', 1)
            ->where('category_id', $movie->category->id)
            ->whereIn('id', $many_genre)
            ->whereNotIn('slug', [$slug])
            ->inRandomOrder()
            ->get();
    
        // Bình luận phim
        $comments = CustomerComment::where('movie_id', $movie->id)
            ->with('customer')
            ->latest()
            ->get();
    
        // Trả về view
        return view('pages.movie', compact(
            'category',
            'genre',
            'country',
            'movie',
            'related',
            'phimhot_sidebar',
            'episode',
            'episode_tapdau',
            'episode_current_list_count',
            'phimhot_trailer',
            'imdb',
            'comments'
        ));
    }
    
    public function watch($slug,$tap){
        
        
        $phimhot_trailer = Movie::where('resolution',2)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('3')->get();
        $phimhot_sidebar = Movie::where('phim_hot',1)->where('status',1)->orderBy('ngaycapnhat','DESC')-> take('5')->get();

        $category = Category::orderBy('id','DESC')->get();
        $genre = Genre::orderBy('id','DESC')->get();
        $country = Country::orderBy('id','DESC')->get();
        $movie = Movie::with('category','genre','country','episode','customer_package')->where('slug',$slug)->where('status',1)->first(); 
        $imdb = Movie::select('id', 'imdb_rating')->get();
        //lấy tập 1
        if(isset($tap)){
            $tapphim = $tap;
            $tapphim = substr($tap, 4,20);
            $episode = Episode::where('movie_id',$movie->id)->where('episode',$tapphim)->first();
        }else{
            $tapphim = 1;
            $episode = Episode::where('movie_id',$movie->id)->where('episode',$tapphim)->first();
        }
        
        return view('pages.watch', compact('category', 'genre', 'country', 'movie','phimhot_sidebar','episode','tapphim','phimhot_trailer','imdb'));
    }
    public function episode(){
        return view('pages.episode');
    }
    public function watchTrailer($slug) {
        $movie = Movie::where('slug', $slug)->first();
        return view('watch_trailer', compact('movie'));
    }
    public function showMovieBookingForm(Request $request, $id)
    {
        $movie = Movie::with('movie_genre', 'category', 'country')->find($id);
        if (!$movie) {
            return redirect()->route('home')->with('error', 'Movie not found.');
        }
            // Lấy danh sách các khung giờ đã được đặt cho bộ phim, phòng, ngày cụ thể
        $bookedSlots = CustomerRoom::where('movie_id', $id)
        ->where('date_to_watch', $request->date_to_watch)  // Điều chỉnh ngày nếu cần
        ->where('room_id', $request->room_id)  // Điều chỉnh phòng nếu cần
        ->pluck('time_slots')
        ->flatten()
        ->toArray();
        $rooms = Room::all();
        $availableDates = collect();
        
      
        for ($i = 1; $i <= 5; $i++) {
            $availableDates->push(now()->addDays($i)->toDateString());
        }

        $category = collect([$movie->category]);
        $genre = $movie->movie_genre;
        $country = collect([$movie->country]);
    
        return view('pages.datve', compact('movie', 'rooms','bookedSlots', 'availableDates', 'category', 'genre', 'country'));
    }
    

    public function storeMovieBooking(Request $request, $id)
    {
        Log::info('storeMovieBooking called', ['request' => $request->all(), 'movie_id' => $id]);
    
        // Xác thực dữ liệu đầu vào
        $validated = $request->validate([
            'date_to_watch' => 'required|date|after:today',
            'room_id' => 'required|exists:rooms,id',
            'time_slots' => 'required|array|min:1',
            'time_slots.*' => 'string',
        ], [
            'date_to_watch.after' => 'Ngày xem phim phải là ngày trong tương lai.',
            'time_slots.min' => 'Bạn phải chọn ít nhất một khung giờ.',
        ]);
    
        Log::info('Validated data', ['validated' => $validated]);
    
        // Lấy ID khách hàng từ session
        $customer_id = Session::get('customer_id');
        if (!$customer_id) {
            return redirect()->back()->withErrors(['error' => 'Không tìm thấy thông tin khách hàng.']);
        }
    
        Log::info('Customer ID from session', ['customer_id' => $customer_id]);
    
        // Lấy số dư khách hàng từ session
        $customer_balance = Session::get('customer_balance');
        if (!$customer_balance) {
            return redirect()->back()->withErrors(['error' => 'Không tìm thấy số dư của bạn.']);
        }
    
        Log::info('Số dư khách hàng:', ['balance' => $customer_balance]);
    
        // Lấy giá phòng từ cơ sở dữ liệu
        $room = Room::findOrFail($validated['room_id']);
        $pricePerSlot = $room->price_room; // Giá của phòng được lưu trong trường price_room
    
        Log::info('Giá phòng:', ['price_per_slot' => $pricePerSlot]);
    
        // Tính tổng tiền dựa trên giá phòng và số lượng khung giờ
        $totalPrice = count($validated['time_slots']) * $pricePerSlot;
    
        Log::info('Tổng tiền:', ['total_price' => $totalPrice]);
    
        // Kiểm tra nếu số dư không đủ
        if ($customer_balance < $totalPrice) {
            return redirect()->route('pricing-plan')->withErrors(['error' => 'Số dư không đủ, vui lòng nạp thêm.']);
        }
    
        // Kiểm tra trùng lặp khung giờ
        foreach ($validated['time_slots'] as $timeSlot) {
            $existingBooking = CustomerRoom::where('date_to_watch', $validated['date_to_watch'])
                ->where('room_id', $validated['room_id'])
                ->whereJsonContains('time_slots', $timeSlot)
                ->first();
    
            if ($existingBooking) {
                return redirect()->back()->withErrors(['error' => "Khung giờ {$timeSlot} đã được đặt cho ngày {$validated['date_to_watch']} và phòng {$validated['room_id']}"]);
            }
        }
    
        DB::beginTransaction();
    
        try {
            // Trừ tiền từ số dư của khách hàng
            $new_balance = $customer_balance - $totalPrice;
            DB::table('customer_balance')->where('id', $customer_id)->update(['balance' => $new_balance]);
    
            // Cập nhật lại số dư trong session
            Session::put('customer_balance', $new_balance);
    
            Log::info('Số dư sau khi trừ:', ['updated_balance' => $new_balance]);
    
            // Lưu thông tin đặt vé
            $bookingData = [
                'customer_id' => $customer_id,
                'movie_id' => $id,
                'room_id' => $validated['room_id'],
                'date_booked' => now(),
                'date_to_watch' => $validated['date_to_watch'],
                'time_slots' => json_encode($validated['time_slots']),
                'price' => $totalPrice,
            ];
    
            Log::info('Dữ liệu trước khi lưu vào customer_rooms:', $bookingData);
    
            CustomerRoom::create($bookingData);
    
            DB::commit();
    
            Log::info('Đặt vé thành công:', ['customer_id' => $customer_id, 'movie_id' => $id]);
    
            session()->flash('message', 'Đặt vé thành công! Số tiền đã trừ: ' . number_format($totalPrice, 0, ',', '.') . ' đ');
            return redirect()->route('datve.show', $id);
        } catch (\Exception $e) {
            DB::rollBack();
    
            Log::error('Lỗi trong quá trình đặt vé:', ['error' => $e->getMessage()]);
    
            return redirect()->back()->withErrors(['error' => 'Đã xảy ra lỗi trong quá trình đặt vé. Vui lòng thử lại.']);
        }
    }
    

    public function updateAvatar(Request $request)
    {
      
        $request->validate([
            'avatar' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);
    
        $customerId = Session::get('customer_id');
        $customer = Customers::find($customerId);
    
        if (!$customer) {
            return back()->with('error', 'Không tìm thấy người dùng.');
        }
    
        // Xóa ảnh cũ nếu có (và không phải mặc định)
        if (!empty($customer->avatar) && $customer->avatar !== 'user.jpg') {
            $oldAvatarPath = public_path('uploads/avatar/' . $customer->avatar);
            if (File::exists($oldAvatarPath)) {
                File::delete($oldAvatarPath);
            }
        }
    
        // Upload ảnh mới
        $file = $request->file('avatar');
        $filename = rand(1000, 9999) . '_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME));
        $extension = $file->getClientOriginalExtension();
        $fullName = $filename . '.' . $extension;
        $file->move(public_path('uploads/avatar'), $fullName);
    
        // Lưu vào DB
        $customer->avatar = $fullName;
        $customer->save();
    
        // Cập nhật session
        Session::put('customer_avatar', 'uploads/avatar/' . $fullName);
    
        return back()->with('success', 'Cập nhật ảnh đại diện thành công.');
    }
    
    

}
