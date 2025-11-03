@extends('layout')
@section('content')
<style>
    body {
        overflow-x: hidden;
    }
    .container {
        max-width: 100%;
        overflow-x: hidden;
    }
</style>

<!-- MainContent -->
<div class="main-content">
    <div class="container-flud">
        <div class="row">
            <div class="col-md-8" style="float:none;margin:0 auto;">
                <div>
                    @if (session()->has('message'))
                        <div class="alert alert-success">
                            {{ session('message') }}
                        </div>
                    @endif
                </div>
                
                <!-- Thông tin cá nhân -->
                <h1 class="trending-text list-inline big-title text-uppercase mt-0">Thông tin cá nhân</h1>
                @php
                    $customer = null;
                    $customer_id = session('customer_id');

                    if ($customer_id) {
                        $customer = \App\Models\Customers::find($customer_id);
                    }
                @endphp

                <table class="table" id="tablephim">
                    <tbody class="order_position">
                        <tr id="info">
                            <td>Tên</td>
                            <td>{{ Session::get('customer_name') }}</td>
                        </tr>
                        <tr id="info">
                            <td>Avatar</td>
                            <td>
                                <form action="{{ route('update.avatar') }}" method="POST" enctype="multipart/form-data">
                                    @csrf

                                    <img src="{{ $customer && $customer->avatar ? asset('uploads/avatar/' . $customer->avatar) : asset('images/user/user.jpg') }}"
                                        alt="Avatar"
                                        style="width: 100px; height: 100px; object-fit: cover; border-radius: 50%; display:block; margin-bottom: 10px;">

                                    <input type="file" name="avatar" required>
                                    <button type="submit" class="btn btn-sm btn-success mt-2">Cập nhật</button>
                                </form>

                            </td>
                        </tr>

                        <tr id="info">
                            <td>Email:</td>
                            <td>{{ Session::get('customer_email') }}</td>
                        </tr>
                        <tr id="info">
                            <td>Gói phim:</td>
                            <td>{{ Session::get('package_name') }}</td>
                        </tr>
                        <tr id="info">
                            <td>Số dư tài khoản:</td>
                            <td>
                                {{ number_format(Session::get('customer_balance'), 0, ',', '.') }}đ
                                <a href="{{ route('nap-the') }}" class="btn btn-primary" style="margin-left: 20px;">
                                    Nạp thêm
                                </a>
                            </td>
                        </tr>
                    </tbody>
                </table> 

                <!-- Bảng vé đã đặt -->
                <h2 class="trending-text list-inline big-title text-uppercase mt-4">Danh sách vé đã đặt</h2>
                @if ($tickets->isEmpty())
                    <p class="text-center">Không có vé nào được tìm thấy.</p>
                @else
                    <table class="table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Phim</th>
                                <th>Phòng</th>
                                <th>Ngày xem</th>
                                <th>Khung giờ</th>
                                <th>Giá</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($tickets as $key => $ticket)
                                <tr>
                                    <td>{{ $key + 1 }}</td>
                                    <td>{{ $ticket->movie->title ?? 'Không xác định' }}</td>
                                    <td>{{ $ticket->room->name ?? 'Không xác định' }}</td>
                                    <td>{{ $ticket->date_to_watch ?? 'Không xác định' }}</td>
                                    <td>
                                        {{ isset($ticket->time_slots) ? implode(', ', json_decode($ticket->time_slots, true)) : 'Không xác định' }}
                                    </td>
                                    <td>
                                        {{ isset($ticket->price) ? number_format($ticket->price, 0, ',', '.') . 'đ' : 'Không xác định' }}
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                @endif
            </div>
        </div>
    </div>
</div>
<div id="tvshows-slider">
    @foreach ($phimhot as $key => $hot) 
    <div>
        <a href="{{ route('movie', ['slug' => $hot->slug]) }}">
            <div class="shows-img" style=" overflow: hidden; position: relative;">
            <img src="{{ asset('uploads/movie/' . $hot->image) }}" class="w-100" alt="{{ $hot->title }}" 
                style="width: 100%; height: 100%; object-fit: cover; background-position: center;">
        
            
                <div class="shows-content">
                    <h4 class="text-white mb-1">{{ $hot->title }}</h4>
                    <div class="movie-time d-flex align-items-center">
                        <div class="badge badge-secondary p-1 mr-2">
                            @if ($hot->resolution == 0)
                                HD
                            @elseif ($hot->resolution == 1)
                                FullHD
                            @else
                                Trailer
                            @endif
                        </div>
                        <span class="text-white">{{ $hot->thoiluong }} min</span>
                    </div>
                </div>
            </div>
        </a>
    </div>
    @endforeach
</div>
@endsection



