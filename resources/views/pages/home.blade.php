
@extends('layout')
@section('content')
    <section id="home" class="iq-main-slider p-0">
        <div id="home-slider" class="slider m-0 p-0">

            @foreach ($phimhot_trailer as $key => $hot)
            <div class="slide slick-bg s-bg-1" style="background-image: url('{{ asset('uploads/movie/' . $hot->image) }}');">
                <div class="container-fluid position-relative h-100">
                    <div class="slider-inner h-100">
                        <div class="row align-items-center h-100">
                            <div class="col-xl-6 col-lg-12 col-md-12">
                                <h1 class="slider-text big-title title text-uppercase" data-animation-in="fadeInLeft" data-delay-in="0.6">
                                    <a href="{{ route('movie', $hot->slug) }}">{{ $hot->name_eng }}</a>
                                </h1>
                                 <div class="d-flex flex-wrap align-items-center fadeInLeft animated"
                                    data-animation-in="fadeInLeft" style="opacity: 1;">
                                    <div class="slider-ratting d-flex align-items-center mr-4 mt-2 mt-md-3">
                                        <!-- Component ImdbRating sẽ hiển thị sao dựa trên điểm imdb_rating -->
                                        <x-imdb-rating :imdbRating="$hot->imdb_rating" />  <p style="font-size: 16px; font-weight: bold; color:aliceblue; margin: 0;"> (IMDB)</p> 
                                    </div>
                                 </div>
                                <div class="trending-list" data-animation-in="fadeInUp" data-delay-in="1.2">
                                    <div class="text-primary title">
                                        Thể Loại: <span class="text-body">
                                            @foreach ($hot->movie_genre as $gen)
                                                <a href="{{ route('genre', $gen->slug) }}">{{ $gen->title }}, </a>
                                             @endforeach
                                        </span>
                                    </div>
                                    <div class="text-primary title">
                                        Quốc Gia: <span class="text-body"><a href="{{ route('country', [$hot->country->slug]) }}">{{ $hot->country->title }}</a></span>
                                    </div>
                                    <div class="text-primary title season">
                                        @if ($hot->season != 0)
                                            Season: <span class="text-body">{{ $hot->season }}</span>
                                        @endif
                                    </div>
                                    <div class="text-primary title Resolution">
                                        Resolution: <span class="text-body">
                                            @if ($hot->resolution == 0)
                                                HD
                                            @elseif ($hot->resolution == 1)
                                                FullHD
                                            @else
                                                Trailer
                                            @endif
                                        </span>
                                    </div>
                                </div>
                                <div class="d-flex align-items-center r-mb-23">
                                    @if(Session::get('customer_id'))
                                        <a href="{{ route('watch_trailer', $hot->slug) }}"
                                           class="btn btn-hover iq-button"
                                           data-animation-in="fadeInUp"
                                           data-delay-in="1.4">
                                            <i class="fa fa-play mr-2" aria-hidden="true"></i>Xem Trailer
                                        </a>
                                        <a href="{{ route('movie', $hot->slug) }}"
                                           class="btn btn-link"
                                           data-animation-in="fadeInUp"
                                           data-delay-in="1.6">
                                            CHI TIẾT
                                        </a>
                                    @else
                                        <a href="{{route('customer-login')}}"
                                           class="btn btn-hover iq-button"
                                           data-animation-in="fadeInUp"
                                           data-delay-in="1.4">
                                            <i class="fa fa-play mr-2" aria-hidden="true"></i>Xem Trailer
                                        </a>
                                        <a href="{{ route('movie', $hot->slug) }}"
                                           class="btn btn-link"
                                           data-animation-in="fadeInUp"
                                           data-delay-in="1.6">
                                            CHI TIẾT
                                        </a>
                                    @endif
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        @endforeach


        </div>
        <svg xmlns="http://www.w3.org/2000/svg" style="display: none;">
            <symbol xmlns="http://www.w3.org/2000/svg" viewBox="0 0 44 44" width="44px" height="44px" id="circle"
                fill="none" stroke="currentColor">
                <circle r="20" cy="22" cx="22" id="test"></circle>
            </symbol>
        </svg>
    </section>
<div class="main-content">

    @foreach ($category_home->sortBy(function($cate_home) {
        // Đặt null về vị trí -1 để nó đứng đầu trong danh sách
        return $cate_home->position === null ? -1 : $cate_home->position;
    }) as $key => $cate_home)
        <section id="iq-favorites">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12 overflow-hidden">
                        <div class="iq-main-header d-flex align-items-center justify-content-between">
                            <h4 class="main-title">{{ $cate_home->title }}</h4>
                            <a class="iq-view-all" href="{{ route('category', $cate_home->slug) }}">Xem thêm</a>
                        </div>
                        <div class="favorites-contens">
                            <ul class="favorites-slider list-inline row p-0 mb-0">
                                @php
                                    // Lấy danh sách phim trong danh mục
                                    $movies = $cate_home->movie;
                                    // Nếu số lượng phim ít hơn 5, chỉ lấy toàn bộ phim
                                    $randomMovies = $movies->count() < 5 ? $movies : $movies->random(5);
                                @endphp
                                
                                @foreach ($randomMovies as $key => $mov)
                                    <li class="slide-item">
                                        <div class="block-images position-relative">
                                            <div class="img-box">
                                                <img src="{{ asset('uploads/movie/' . $mov->image) }}" class="img-fluid" alt="">
                                            </div>
                                            <div class="block-description">
                                                <h6 class="iq-title">
                                                    @if(Session::get('customer_id'))
                                                        <a href="{{ route('movie', $mov->slug) }}">{{ $mov->title }}</a>
                                                    @else
                                                        <a href="{{ route('customer-login') }}">{{ $mov->title }}</a>
                                                    @endif
                                                </h6>
                                                <div class="movie-time d-flex align-items-center my-2">
                                                    <div class="badge badge-secondary p-1 mr-2">
                                                        @if ($mov->resolution == 0)
                                                            HD
                                                        @elseif ($mov->resolution == 1)
                                                            FullHD
                                                        @else
                                                            Trailer
                                                        @endif
                                                    </div>
                                                    <div class="badge badge-secondary p-1 mr-2">
                                                        @if ($mov->sub == 0)
                                                            Phụ Đề
                                                        @else
                                                            Thuyết Minh
                                                        @endif
                                                    </div>
                                                    <div class="badge badge-secondary p-1 mr-2">
                                                        @if ($mov->season != 0)
                                                            Season {{ $mov->season }}
                                                        @endif
                                                    </div>
                                                    <span class="text-white">{{ $mov->thoiluong }}</span>
                                                </div>
                                                <x-imdb-rating :imdbRating="$mov->imdb_rating" /> 
                                                <div class="hover-buttons">
                                                    @if(Session::get('customer_id'))
                                                        <a href="{{ route('movie', $mov->slug) }}">
                                                            <span class="btn btn-hover iq-button">
                                                                <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                                Xem phim
                                                            </span>
                                                        </a>
                                                    @else
                                                        <a href="{{ route('customer-login') }}">
                                                            <span class="btn btn-hover iq-button">
                                                                <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                                Xem phim
                                                            </span>
                                                        </a>
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                    </li>
                                @endforeach
                                
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    @endforeach
    


        {{-- sidebar phim hot --}}

        {{-- end: sidebar phim hot --}}
    </div> 
    <section id="iq-suggestede">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12 overflow-hidden">
                        <div class="iq-main-header d-flex align-items-center justify-content-between">
                            <h4 class="main-title">Movies We Recommend</h4>
                        </div>
                        <div class="suggestede-contens">
                            <ul class="list-inline favorites-slider row p-0 mb-0">
                                @foreach ($movie_recommend as $key => $rec)
                                <li class="slide-item">
                                    <div class="block-images position-relative">
                                        <div class="img-box">
                                            <img src="{{ asset('uploads/movie/' . $rec->image) }}" class="img-fluid" alt="">
                                        </div>
                                        <div class="block-description">
                                            <h6 class="iq-title">
                                                @if(Session::get('customer_id'))
                                                    <a href="{{ route('movie', $rec->slug) }}">{{ $rec->title }}</a>
                                                @else
                                                    <a href="{{ route('customer-login') }}">{{ $rec->title }}</a>
                                                @endif
                                            </h6>
                                            <div class="movie-time d-flex align-items-center my-2">
                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($rec->resolution == 0)
                                                        HD
                                                    @elseif ($rec->resolution == 1)
                                                        FullHD
                                                    @else
                                                        Trailer
                                                    @endif
                                                </div>
                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($rec->sub == 0)
                                                        Phụ Đề
                                                    @else
                                                        Thuyết Minh
                                                    @endif
                                                </div>

                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($rec->season != 0)
                                                        Season {{ $rec->season }}
                                                    @endif
                                                </div>
                                                <span class="text-white">{{ $rec->thoiluong }}</span>    
                                            </div>  
                                            <x-imdb-rating :imdbRating="$rec->imdb_rating" />
                                            <div class="hover-buttons">
                                                @if(Session::get('customer_id'))
                                                <a href="{{ route('movie',$rec->slug )}}">
                                                    <span class="btn btn-hover iq-button">
                                                        <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                        Xem ngay
                                                    </span>
                                                </a>
                                                @else
                                                <a href="{{ route('customer-login')}}">
                                                    <span class="btn btn-hover iq-button">
                                                        <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                        Xem ngay
                                                    </span>
                                                </a>


                                                @endif
                                            </div>
                                        </div>

                                    </div>
                                </li>
                                @endforeach
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
    </section>
    <section id="iq-topten">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12 overflow-hidden">
                    <div class="topten-contents">
                        <h4 class="main-title iq-title topten-title">
                            Top 10 Movies được đánh giá tích cực cao nhất Website
                        </h4>
                 
                        <ul id="top-ten-slider" class="list-inline p-0 m-0 d-flex align-items-center">
                            @foreach ($top_imdb as $movie)
                            <li class="slick-bg">
                                <a href="{{ route('movie', $movie->slug) }}">
                                    <img src="{{ asset('uploads/movie/' . $movie->image) }}" class="img-fluid w-100" alt="{{ $movie->title }}" />
                                    
                                </a>
                            </li>
                            @endforeach
                        </ul>
                        <div class="vertical_s">
                            <ul id="top-ten-slider-nav" class="list-inline p-0 m-0 d-flex align-items-center">
                                @foreach ($top_positive_movies as $movie)
                                <li>
                                    <div class="block-images position-relative">
                                        <a href="{{ route('movie', $movie->slug) }}">
                                            <img src="{{ asset('uploads/movie/' . $movie->image) }}" class="img-fluid w-100" alt="{{ $movie->title }}" />
                                        </a>
                                        <div class="block-description">
                                            <h5>{{ $movie->title }}</h5>
                                            <div class="movie-time d-flex align-items-center my-2">
                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($movie->resolution == 0)
                                                        HD
                                                    @elseif ($movie->resolution == 1)
                                                        FullHD
                                                    @else
                                                        Trailer
                                                    @endif
                                                </div>
                                                <span class="text-white">
                                                    @if ($movie->season != 0)
                                                     Season {{ $movie->season }}
                                                    @endif
                                                </span>
                                              </div>
                                              <div class="text-primary title" style="padding: 5px; display: flex; align-items: center;">
                                                <x-imdb-rating :imdbRating="$movie->imdb_rating" style="margin-right: 5px;" />
                                                <p style="font-size: 16px; font-weight: bold; color:aliceblue; margin: 0;"> (IMDB)</p> 
                                            </div>
                                              <div class="hover-buttons">
                                                @if(Session::get('customer_id'))
                                                <a href="{{ route('movie', $movie->slug) }}">
                                                    <span class="btn btn-hover iq-button">
                                                        <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                        Xem phim
                                                    </span>
                                                </a>
                                                @else
                                                <a href="{{ route('customer-login') }}">
                                                    <span class="btn btn-hover iq-button">
                                                        <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                        Xem phim
                                                    </span>
                                                </a>
                                                @endif
                                            </div>
                                        </div>
                                    </div>
                                </li>
                                @endforeach
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

   
    <section id="iq-suggestede_2">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12 overflow-hidden">
                    <div class="iq-main-header d-flex align-items-center justify-content-between">
                        <h4 class="main-title"> Top 10 Movies có điểm (Imdb) cao nhất website</h4>
                    </div>
                    <div class="suggestede-contens">
                        <ul class="list-inline favorites-slider row p-0 mb-0">
                            @foreach ($top_imdb as $key => $rec)
                            <li class="slide-item">
                                <div class="block-images position-relative">
                                    <div class="img-box">
                                        <img src="{{ asset('uploads/movie/' . $rec->image) }}" class="img-fluid" alt="">
                                    </div>
                                    <div class="block-description">
                                        <h6 class="iq-title">
                                            @if(Session::get('customer_id'))
                                                <a href="{{ route('movie', $rec->slug) }}">{{ $rec->title }}</a>
                                            @else
                                                <a href="{{ route('customer-login') }}">{{ $rec->title }}</a>
                                            @endif
                                        </h6>
                                        <div class="movie-time d-flex align-items-center my-2">
                                            <div class="badge badge-secondary p-1 mr-2">
                                                @if ($rec->resolution == 0)
                                                    HD
                                                @elseif ($rec->resolution == 1)
                                                    FullHD
                                                @else
                                                    Trailer
                                                @endif
                                            </div>
                                            <div class="badge badge-secondary p-1 mr-2">
                                                @if ($rec->sub == 0)
                                                    Phụ Đề
                                                @else
                                                    Thuyết Minh
                                                @endif
                                            </div>

                                            <div class="badge badge-secondary p-1 mr-2">
                                                @if ($rec->season != 0)
                                                    Season {{ $rec->season }}
                                                @endif
                                            </div>
                                            <span class="text-white">{{ $rec->thoiluong }}</span>
                                        </div>
                                        <div class="text-primary title" style="padding: 5px; display: flex; align-items: center;">
                                            <x-imdb-rating :imdbRating="$rec->imdb_rating" style="margin-right: 5px;" />
                                            <p style="font-size: 16px; font-weight: bold; color:aliceblue; margin: 0;"> (IMDB)</p> 
                                        </div>
                                        <div class="hover-buttons">
                                            @if(Session::get('customer_id'))
                                            <a href="{{ route('movie',$rec->slug )}}">
                                                <span class="btn btn-hover iq-button">
                                                    <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                    Xem ngay
                                                </span>
                                            </a>
                                            @else
                                            <a href="{{ route('customer-login')}}">
                                                <span class="btn btn-hover iq-button">
                                                    <i class="fa fa-play mr-1" aria-hidden="true"></i>
                                                    Xem ngay
                                                </span>
                                            </a>


                                            @endif
                                        </div>
                                    </div>

                                </div>
                            </li>
                            @endforeach
                     </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <section id="parallex" class="parallax-window" 
    style="background: url('{{ asset('uploads/movie/' . $phim_hot_random[0]->image) }}') center center; background-size: cover; background-attachment: fixed;">
    <div class="container-fluid h-100">
        <div class="row align-items-center justify-content-center h-100 parallaxt-details">
            <div class="col-lg-4 r-mb-23">
                <div class="text-left">
                    <h1 class="slider-text big-title title text-uppercase" data-animation-in="fadeInLeft" data-delay-in="0.6">
                        <!-- Liên kết tới trang chi tiết phim -->
                        <a href="{{ route('movie', $phim_hot_random[0]->slug) }}">{{ $phim_hot_random[0]->name_eng }}</a>
                    </h1>
                    <div class="parallax-ratting d-flex align-items-center mt-3 mb-3">
                        <!-- Hiển thị điểm IMDb -->
                        <x-imdb-rating :imdbRating="$phim_hot_random[0]->imdb_rating" />
                    </div>
                    <div class="movie-time d-flex align-items-center mb-3">
                        <div class="badge badge-secondary mr-3">
                            @if ($rec->resolution == 0)
                            HD
                        @elseif ($rec->resolution == 1)
                            FullHD
                        @else
                            Trailer
                        @endif
                        </div>
                        <!-- Thời gian phim -->
                        <h6 class="text-white">{{ $phim_hot_random[0]->duration }}</h6>
                    </div>
                    {{-- <p>{{ $phim_hot_random[0]->description }}</p> --}}
                    <div class="parallax-buttons">
                        <!-- Các nút xem ngay và chi tiết -->
                        <a href="{{ route('movie', $phim_hot_random[0]->slug) }}" class="btn btn-hover">Xem Ngay</a>
                        <a href="{{ route('movie', $phim_hot_random[0]->slug) }}" class="btn btn-link">CHI TIẾT</a>
                    </div>
                </div>
            </div>
            <div class="col-lg-8">
                <div class="parallax-img">
                    <!-- Hình ảnh của phim hot random -->
                    <a href="{{ route('movie', $phim_hot_random[0]->slug) }}">
                        <img src="{{ asset('uploads/movie/' . $phim_hot_random[0]->image) }}" class="img-fluid w-100" alt="{{ $phim_hot_random[0]->title }}">
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>




@endsection
