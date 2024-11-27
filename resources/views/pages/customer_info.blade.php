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
    <<!-- MainContent -->
<div class="main-content">

    <div class="container-flud">
        <div class="row" >
            <div class="col-md-8" style="float:none;margin:0 auto;">
                <div>
                    @if (session()->has('message'))
                        <div class="alert alert-success">
                            {{ session('message') }}
                        </div>
                    @endif
                </div>
                
                    <h1 class="trending-text list-inline big-title text-uppercase mt-0">Thông tin cá nhân</h1>
                    <table class="table" id="tablephim">
                        <tbody class="order_position">
                                <tr id="info">
                                    <td>Tên</td>
                                    <td>{{ Session::get('customer_name') }}</td>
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
    </div>

    
</div>


@endsection