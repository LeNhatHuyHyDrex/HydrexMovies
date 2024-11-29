@extends('layout')
@section('content')

</style>
    <section class=" overlay-wrapper iq-main-slider">
        <div class="img_pMovie" style="padding-top: 80px; overflow: hidden; "> <!-- Đặt chiều cao phù hợp -->
            <img src="{{ asset('uploads/movie/' . $movie->image) }}"
                style="width: 100%; height: 100%; object-fit: cover; background-position: center;">
        </div>
        <div class="banner-caption">
            @if ($movie->resolution != 2)
                <div class="position-relative mb-4">
                    <a href="{{ route('category', [$movie->category->slug]) }}" class="d-flex align-items-center">
                        <div class="play-button">
                            <a href="{{ url('xem-phim/' . $movie->slug . '/tap-' . $episode_tapdau->episode) }}">
                                <i class="fa fa-play"></i>
                            </a>

                        </div>
                        <h4 class="w-name text-white font-weight-700">{{ $movie->title }}</h4>
                    </a>
                </div>
            @endif
        </div>
    </section>
    <!-- Banner End -->
    <!-- MainContent -->
    <div class="main-content">
        <section class="movie-detail container-fluid">
            <div class="row">
                <div class="col-lg-12">
                    <div class="trending-info g-border">
                        <h1 class="trending-text list-inline big-title text-uppercase mt-0">{{ $movie->title }}</h1>

                        <h5 class="trending-text big-title mt-0">{{ $movie->name_eng }}</h5>
                        <div class="text-primary title" style="padding: 5px">
                            <x-imdb-rating :imdbRating="$movie->imdb_rating" />
                        </div>
                       

                        <div class="text-primary title" style="padding: 5px">
                            Thể Loại: <span class="text-body">

                                @foreach ($movie->movie_genre as $gen)
                                    <a href="{{ route('genre', $gen->slug) }}">{{ $gen->title }} </a>
                                @endforeach
                            </span>
                        </div>
                        <div class="text-primary title" style="padding: 5px">
                            Danh Mục: <span class="text-body"><a
                                    href="{{ route('category', [$movie->category->slug]) }}">{{ $movie->category->title }}</a></span>
                        </div>
                        <div class="text-primary title" style="padding: 5px">
                            Quốc Gia: <span class="text-body"><a
                                    href="{{ route('country', [$movie->country->slug]) }}">{{ $movie->country->title }}</a></span>
                        </div>
                        <div class="text-primary title thoiluong " style="padding: 5px">
                            Thời lượng: <span class="text-body">{{ $movie->thoiluong }}</span>
                        </div>
                        <div class="text-primary title tapphim " style="padding: 5px">
                            Tập phim: <span class="text-body">{{ $episode_current_list_count }}/{{ $movie->sotap }}</span>
                        </div>
                        <div class="text-primary title Resolution" style="padding: 5px">
                            Resolution: <span class="text-body">
                                @if ($movie->resolution == 0)
                                    HD
                                @elseif ($movie->resolution == 1)
                                    FullHD
                                @else
                                    Trailer
                                @endif
                            </span>
                        </div>
                        <div class="text-primary title Season" style="padding-left: 5px">
                            @if ($movie->season != 0)
                                Season:
                                <span class="text-body">
                                    {{ $movie->season }}
                                </span>
                            @endif
                        </div>
                        <div class="text-primary title Tags" style="padding: 5px">
                            Tags: <span class="text-body">
                                @if ($movie->tags != null)
                                    @php
                                        $tags = [];
                                        $tags = explode(',', $movie->tags);
                                    @endphp
                                    @foreach ($tags as $key => $tag)
                                        <a href="{{ url('tag/' . $tag) }}">{{ $tag }}</a>
                                    @endforeach
                                @else
                                    {{ $movie->title }}
                                @endif
                            </span>
                        </div>
                        @if ($movie->thuocphim == 'phimbo')
                            <div class="text-primary title tapphim " style="padding: 5px">
                                Tập phim mới cập nhật:
                                <ul class="list-inline p-0 m-0 share-icons music-play-lists" style="padding: 10px">
                                    @if ($episode)
                                        @foreach ($episode as $key => $ep)
                                            <a href="{{ url('xem-phim/' . $ep->movie->slug . '/tap-' . $ep->episode) }}">
                                                <li><span class="text-primary title" style="font-size: 25px; "
                                                        style="font-style: italic">{{ $ep->episode }}</span></li>
                                            </a>
                                        @endforeach
                                    @endif
                                </ul>
                            </div>
                        @endif
                        <h6 style="padding: 10px">NỘI DUNG PHIM:</h6>
                        <p style="padding: 10px"> {{ $movie->description }}</p>
                        {{-- trailer phim --}}
                        <div class="text-primary title" style="padding: 5px">
                            Trailer: <span class="text-body">
                                <iframe width="100%" height="600"
                                    src="https://www.youtube.com/embed/{{ $movie->trailer }}" title="YouTube video player"
                                    frameborder="0"
                                    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                    allowfullscreen>
                                </iframe>
                            </span>
                        </div>
                        {{-- Bình luận phim --}}
                        <div class="text-primary title" style="padding: 5px">
                            Bình luận: <span class="text-body">
                                @php
                                    $current_url = Request::url();
                                @endphp
                                <div class="fb-comments-container" style="color: white;">
                                    <div class="fb-comments" data-href="{{ $current_url }}" data-width="100%"
                                        data-numposts="5"></div>
                                </div>
                            </span>
                        </div>



                    </div>
                </div>
            </div>
        </section>
        <section class="container-fluid seasons">
            <div class="tab-content">
                <div id="episodes" class="tab-pane fade active show" role="tabpanel">
                    <div class="block-space">
                        <div class="row">

                            @foreach ($movie->episode as $key => $ep)
                                <div class="col-1-5 col-md-6 iq-mb-30">

                                    <div class="epi-box">

                                        <div class="epi-img position-relative">
                                            <img src="{{ asset('uploads/movie/' . $movie->image) }}"
                                                class="img-fluid img-zoom" alt="">

                                            <div class="episode-play-info">
                                                <div class="episode-play">
                                                    <a href="{{ url('xem-phim/' . $ep->movie->slug . '/tap-' . $ep->episode) }}">
                                                        <i class="fas fa-play mr-1"></i>
                                                    </a>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="epi-desc p-3">
                                            <a href="{{ url('xem-phim/' . $movie->slug . '/tap-' . $ep->episode) }}">
                                                <div class="d-flex align-items-center justify-content-between">
                                                    <h6 class="text-white">{{ $movie->title }}</h6>
                                                    <span class="text-primary">{{ $movie->thoiluong }}</span>
                                                </div>

                                                <h6 class="epi-name text-white mb-0"> Tập {{ $ep->episode }}
                                                </h6>
                                            </a>

                                        </div>

                                    </div>

                                </div>
                            @endforeach

                        </div>
                    </div>
                </div>

            </div>

        </section>
        <section id="iq-tvthrillers" class="s-margin">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12 overflow-hidden">
                        <div class="iq-main-header d-flex align-items-center justify-content-between">
                            <h4 class="main-title">CÓ THỂ BẠN MUỐN XEM</h4>
                            {{-- <a class="iq-view-all" href="movie-category.html">Xem thêm</a> --}}
                        </div>
                        <div class="tvthrillers-contens">
                            <ul class="favorites-slider list-inline row p-0 mb-0">
                                @foreach ($related as $key => $hot)
                                    <li class="slide-item">

                                        <div class="block-images position-relative">
                                            <div class="img-box">
                                                <img src="{{ asset('uploads/movie/' . $hot->image) }}" class="img-fluid"
                                                    alt="">
                                            </div>
                                            <div class="block-description">
                                                <h6 class="iq-title">
                                                    @if (Session::get('customer_id'))
                                                        <a
                                                            href="{{ route('movie', $hot->slug) }}">{{ $hot->title }}</a>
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
                                                        @if ($hot->season != 0)
                                                            Season {{ $hot->season }}
                                                        @endif
                                                    </div>
                                                    <span class="text-white">{{ $hot->thoiluong }}</span>
                                                </div>
                                                <div class="hover-buttons">
                                                    <a href="{{ route('movie', $hot->slug) }}">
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
    </div>

    
        
@endsection
