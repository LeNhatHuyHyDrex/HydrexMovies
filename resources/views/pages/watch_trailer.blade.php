@extends('layout')
@section('content')

<div class="main-content">
    <section class="movie-detail container-fluid">
        <style type="text/css">
            .iframe_trailer iframe {
                width: 100%;
                height: 750px;
            }
        </style>
        <div class="iframe_trailer">
            <div class="text-primary title" style="padding: 5px">
                <span class="text-body">
                    <iframe width="100%" height="750"
                        src="https://www.youtube.com/embed/{{ $movie->trailer }}"
                        title="YouTube video player" frameborder="0"
                        allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                        allowfullscreen>
                    </iframe>
                </span>
            </div>
        </div>
    </section>

    <section class="movie-detail container-fluid">
        <div class="row">
            <div class="col-lg-12">
                <div class="trending-info season-info g-border">
                    <h1 style="font-size: 50px; padding: 10px">Trailer: {{ $movie->title }}</h1>
                    <h6 style="padding: 10px">NỘI DUNG PHIM:</h6>
                    <p style="padding: 10px">{{ $movie->description }}</p>
                </div>
            </div>
        </div>
    </section>
    <div class="movie-detail container-fluid">
        <h4 class="main-title" style="color: rgb(255, 255, 255);">Bình luận</h4>
        <div class="text-primary title" style="padding: 5px"><span class="text-body">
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

@endsection