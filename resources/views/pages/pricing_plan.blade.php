@extends('layout')
@section('content')
    
<!-- MainContent -->
<div class="main-content">
    <div class="container-fluid"> <!-- Đổi thành container-fluid để chiếm toàn bộ chiều rộng -->
        <div>
            @if (session()->has('message'))
                <div class="alert alert-success">
                    {{ session('message') }}
                </div>
            @endif
        </div>
        
        <!-- Bảng với responsive -->
        <div class="table-responsive">
            <table class="table" id="tablephim">
                <thead>
                    <tr>
                        {{-- <th scope="col">#</th> --}}
                        <th scope="col">Title</th>
                        <th scope="col">Description</th>
                        <th scope="col">Price</th>
                        {{-- <th scope="col">Active</th> --}}
                        <th scope="col">Manage</th>
                    </tr>
                </thead>
                <tbody class="order_position">
                    @foreach ($list as $key => $package)
                        <tr id="{{ $package->id }}">
                            {{-- <th scope="row">{{ $key }}</th> --}}
                            <td>{{ $package->title }}</td>
                            <td>{{ $package->description }}</td>
                            <td>{{ number_format($package->price, 0, ',', '.') }}đ</td>
                            {{-- <td>
                                @if ($package->status)
                                    Hiển thị
                                @else
                                    Không hiển thị
                                @endif
                            </td> --}}
                            <td>
                                @if (!Session::get('customer_email'))
                                    <a href="{{ route('customer-login') }}" class="btn btn-success">Mua gói</a>
                                @else
                                    <form method="POST" action="{{ route('buy-package') }}">
                                        @csrf
                                        <input type="hidden" value="{{ $package->id }}" name="package_id">
                                        <input type="hidden" value="{{ $package->price }}" name="package_price">
                                        @if (Session::get('package_id') != $package->id)
                                            @if (Session::get('package_id') < $package->id)
                                                <a href="{{ route('change-package', [$package->id]) }}"
                                                    class="btn btn-primary">Thay gói này</a>
                                            @else
                                                <span class="text text-muted">Gói thấp hơn</span>
                                            @endif
                                        @else
                                            <span class="text text-success">Gói đang dùng</span>
                                        @endif
                                    </form>
                                @endif
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        
        <!-- TV Shows Slider -->
        <div id="tvshows-slider">
            @foreach ($phimhot as $key => $hot)
                <div>
                    <a href="{{ route('movie', ['slug' => $hot->slug]) }}">
                        <div class="shows-img" style="overflow: hidden; position: relative;">
                            <img src="{{ asset('uploads/movie/' . $hot->image) }}" class="w-100 img-fluid"
                                 alt="{{ $hot->title }}"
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

    <!-- Responsive CSS adjustments -->

</div>
@endsection


