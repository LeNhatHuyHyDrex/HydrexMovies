@extends('layout')
@section('content')
    {{-- <section class="iq-main-slider p-0">
        <div id="tvshows-slider">
            <div>
                <a href="movie-details.html">
                    <div class="shows-img">
                        <img src="{{ asset('images/movie-banner/1.jpg') }}" class="w-100" alt="">
                        <div class="shows-content">
                            <h4 class="text-white mb-1">Open Dead Shot</h4>
                            <div class="movie-time d-flex align-items-center">
                                <div class="badge badge-secondary p-1 mr-2">13+</div>
                                <span class="text-white">2h 20m</span>
                            </div>
                        </div>
                    </div>
                </a>
            </div>
            <div>
                <a href="movie-details.html">
                    <div class="shows-img">
                        <img src="{{ asset('images/movie-banner/2.jpg') }}" class="w-100" alt="">
                        <div class="shows-content">
                            <h4 class="text-white mb-1">Jumbo Queen</h4>
                            <div class="movie-time d-flex align-items-center">
                                <div class="badge badge-secondary p-1 mr-2">9+</div>
                                <span class="text-white">2h 40m</span>
                            </div>
                        </div>
                    </div>
                </a>
            </div>
            <div>
                <a href="movie-details.html">
                    <div class="shows-img">
                        <img src="{{ asset('images/movie-banner/3.jpg') }}" class="w-100" alt="">
                        <div class="shows-content">
                            <h4 class="text-white mb-1">The Lost Journey</h4>
                            <div class="movie-time d-flex align-items-center">
                                <div class="badge badge-secondary p-1 mr-2">20+</div>
                                <span class="text-white">2h 15m</span>
                            </div>
                        </div>
                    </div>
                </a>
            </div>
        </div>
        <div class="dropdown genres-box">
            <button class="btn btn-secondary dropdown-toggle" type="button" id="dropdownMenuButton" data-toggle="dropdown"
                aria-haspopup="true" aria-expanded="false">
                Genres
            </button>
            <div class="dropdown-menu three-column" aria-labelledby="dropdownMenuButton">
                <a class="dropdown-item" href="#">Hindi</a>
                <a class="dropdown-item" href="#">Tamil</a>
                <a class="dropdown-item" href="#">Punjabi</a>
                <a class="dropdown-item" href="#">English</a>
                <a class="dropdown-item" href="#">Comedies</a>
                <a class="dropdown-item" href="#">Action</a>
                <a class="dropdown-item" href="#">Romance</a>
                <a class="dropdown-item" href="#">Dramas</a>
                <a class="dropdown-item" href="#">Bollywood</a>
                <a class="dropdown-item" href="#">Hollywood</a>
                <a class="dropdown-item" href="#">Children & Family</a>
                <a class="dropdown-item" href="#">Award-Winning</a>
            </div>
        </div>
    </section> --}}
    <!-- Slider End -->
    <!-- MainContent -->
    <div class="main-content">
        <section id="iq-favorites">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12 overflow-hidden">
                        
                        <div class="iq-main-header d-flex align-items-center justify-content-between" style="padding-top: 80px;">
                            <h4 class="main-title">{{ $genre_slug->title }}</h4>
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
                                                    <span class="text-white">{{ $mov->thoiluong }}</span>
                                                </div>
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
                                            {{-- </div>
                                            <div class="block-social-info">
                                                <ul class="list-inline p-0 m-0 music-play-lists">
                                                    <li class="share">
                                                        <span><i class="ri-share-fill"></i></span>
                                                        <div class="share-box">
                                                            <div class="d-flex align-items-center">
                                                                <a href="https://www.facebook.com/sharer?u=https://iqonic.design/wp-themes/streamit_wp/movie/shadow/"
                                                                    target="_blank" rel="noopener noreferrer"
                                                                    class="share-ico" tabindex="0"><i
                                                                        class="ri-facebook-fill"></i></a>
                                                                <a href="https://twitter.com/intent/tweet?text=Currentlyreading"
                                                                    target="_blank" rel="noopener noreferrer"
                                                                    class="share-ico" tabindex="0"><i
                                                                        class="ri-twitter-fill"></i></a>
                                                                <a href="#"
                                                                    data-link="https://iqonic.design/wp-themes/streamit_wp/movie/shadow/"
                                                                    class="share-ico iq-copy-link" tabindex="0"><i
                                                                        class="ri-links-fill"></i></a>
                                                            </div>
                                                        </div>
                                                    </li>
                                                    <li>
                                                        <span><i class="ri-heart-fill"></i></span>
                                                        <span class="count-box">19+</span>
                                                    </li>
                                                    <li><span><i class="ri-add-line"></i></span></li>

                                                </ul>
                                            </div> --}}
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
                            <h4 class="main-title">Top Phim {{ $genre_slug->title }} Hay Nhất</h4>
                        </div>
                        <div class="upcoming-contens">
                            <ul class="favorites-slider list-inline row p-0 mb-0">
                                @foreach ($phimhot as $key => $hot)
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
