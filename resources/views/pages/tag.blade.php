@extends('layout')
@section('content')
<section class="iq-main-slider p-0">
    <div id="tvshows-slider">
        @foreach ($phimhot as $key => $hot) 
        <div>
            <a href="{{ route('movie', ['slug' => $hot->slug]) }}">
                <div class="shows-img" style=" overflow: hidden; height: 500px; position: relative;">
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
                            <span class="text-white">{{ $hot->thoiluong }}</span>
                        </div>
                    </div>
                </div>
            </a>
        </div>
        @endforeach
    </div>
</section>
    <!-- Slider End -->
    <!-- MainContent -->
    <div class="main-content">

        <section id="iq-favorites">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12 overflow-hidden">
                        <div class="iq-main-header d-flex align-items-center justify-content-between">
                            <h4 class="main-title">Phim Theo Tags: {{ $tag }}</h4>
                        </div>


                        <div class="favorites-contens">
                            <ul class="favorites-slider list-inline  row p-0 mb-0">
                                @foreach ($movie as $key => $mov)
                                    <li class="slide-item">
                                        <div class="block-images position-relative">
                                            <div class="img-box">
                                                <img src="{{ asset('uploads/movie/' . $mov->image) }}" class="img-fluid"
                                                    alt="">
                                            </div>
                                            <div class="block-description">
                                                <h6 class="iq-title">
                                                    @if(Session::get('customer_id'))
                                                        <a href="{{ route('movie', $mov->slug) }}">{{ $mov->title }}</a>
                                                    @else
                                                        <a href="{{ route('customer-login') }}">{{ $mov->title }}</a>
                                                    @endif
                                                </h6>
                                                {{-- <p class="iq-title"><a href="show-details.html">{{$mov->name_eng}}</a></p> --}}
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
                                                    <span class="text-white">{{$mov->thoiluong}}</span>
                                                </div>
                                                <x-imdb-rating :imdbRating="$mov->imdb_rating" />
                                                <div class="hover-buttons">
                                                    @if(Session::get('customer_id'))
                                                    <a href="{{ route('movie',$mov->slug )}}">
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
        <section id="iq-upcoming-movie">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12 overflow-hidden">
                        <div class="iq-main-header d-flex align-items-center justify-content-between">
                            <h4 class="main-title">Top Phim có {{ $tag }} Hay Nhất</h4>
                        </div>
                        <div class="upcoming-contens">
                            <ul class="favorites-slider list-inline row p-0 mb-0">
                                @foreach ($phimhot_tags as $key => $hot)
                                <li class="slide-item">
                                    <div class="block-images position-relative">
                                        <div class="img-box">
                                            <img src="{{ asset('uploads/movie/' . $hot->image) }}" class="img-fluid" alt="">
                                        </div>
                                        <div class="block-description">
                                            <h6 class="iq-title">
                                                @if(Session::get('customer_id'))
                                                    <a href="{{ route('movie', $hot->slug) }}">{{ $hot->title }}</a>
                                                @else
                                                    <a href="{{ route('customer-login') }}">{{ $hot->title }}</a>
                                                @endif
                                            </h6>
                                            <div class="movie-time d-flex align-items-center my-2">
                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($hot->resolution == 0)
                                                        HD
                                                    @elseif ($hot->resolution == 1)
                                                        FullHD
                                                    @else
                                                        Trailer
                                                    @endif
                                                </div>
                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($hot->sub == 0)
                                                        Phụ Đề
                                                    @else
                                                        Thuyết Minh
                                                    @endif
                                                </div>

                                                <div class="badge badge-secondary p-1 mr-2">
                                                    @if ($hot->season != 0)
                                                        Season {{ $hot->season }}
                                                    @endif
                                                </div>
                                                <span class="text-white">{{ $hot->thoiluong }}</span>
                                            </div>
                                            <x-imdb-rating :imdbRating="$hot->imdb_rating" />
                                            <div class="hover-buttons">
                                                @if(Session::get('customer_id'))
                                                <a href="{{ route('movie',$hot->slug )}}">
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
    </div>
@endsection
