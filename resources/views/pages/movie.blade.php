@extends('layout')
@section('content')


<section class="overlay-wrapper iq-main-slider">
    <div class="img_pMovie" style="padding-top: 80px; overflow: hidden;"> 
        <!-- Đặt chiều cao phù hợp -->
        <img src="{{ asset('uploads/movie/' . $movie->image) }}" style="width: 100%; height: 100%; object-fit: cover; background-position: center;">
    </div>
    <div class="banner-caption">
        @if ($movie->resolution != 2)
            <div class="position-relative mb-4">
                @if ($movie->copyright == 0)
                    <div class="alert alert-warning text-center">
                        Phim này chưa thể chiếu vì vấn đề bản quyền. Bạn có thể đặt vé tới để xem trực tiếp với những dịch vụ ưu đãi.
                    </div>
                @else
                    <a href="{{ route('category', [$movie->category->slug]) }}" class="d-flex align-items-center">
                        <div class="play-button">
                            <a href="{{ url('xem-phim/' . $movie->slug . '/tap-' . $episode_tapdau->episode) }}">
                                <i class="fa fa-play"></i>
                            </a>
                        </div>
                        <h4 class="w-name text-white font-weight-700">{{ $movie->title }}</h4>
                    </a>
                @endif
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
                        <div class="booking-button">
                            <a href="javascript:void(0)" class="btn btn-booking iq-button" onclick="showPopup()">
                                Đặt vé xem phim
                            </a>
                        </div>
                    <!-- Popup -->
                    <div id="bookingPopup" class="popup-overlay">
                        <div class="popup-content">
                            <img src="{{ asset('images/phongchieu.png') }}" alt="Phòng chiếu" class="popup-image">
                            <div class="popup-description">
                                <p>- Là mô hình xem phim mà các cặp đôi hoặc nhóm bạn có thể cùng nhau xem phim ở trong phòng.</p>
                                <p>- Ở đây có phục vụ ăn uống, phòng sạch sẽ, ấm cúng, sẽ đem đến cho bạn trải nghiệm xem phim thú vị hơn.</p>
                            </div>
                            <div class="popup-buttons">
                                <a href="{{ route('booking', $movie->id) }}" class="btn btn-agree">Đồng ý</a>
                                <button class="btn btn-cancel" onclick="closePopup()">Hủy</button>
                            </div>
                        </div>
                    </div>
                        
                        
                        
                        <div class="text-primary title" style="padding: 5px; display: flex; align-items: center;">
                            <x-imdb-rating :imdbRating="$movie->imdb_rating" style="margin-right: 5px;" />
                            <p style="font-size: 16px; font-weight: bold; color:aliceblue; margin: 0;"> (IMDB)</p> 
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
                        <div class="text-primary title tapphim" style="padding: 5px">
                            Tập phim mới cập nhật:
                            <ul class="list-inline p-0 m-0 share-icons music-play-lists" style="padding: 10px">
                                @if ($episode)
                                    @foreach ($episode as $key => $ep)
                                        @if ($movie->copyright == 1)
                                            <!-- Hiển thị liên kết nếu copyright = 1 -->
                                            <a href="{{ url('xem-phim/' . $ep->movie->slug . '/tap-' . $ep->episode) }}">
                                                <li>
                                                    <span class="text-primary title" style="font-size: 25px; font-style: italic;">
                                                        {{ $ep->episode }}
                                                    </span>
                                                </li>
                                            </a>
                                        @else
                                            <!-- Hiển thị chỉ là chữ nếu copyright = 0 -->
                                            <li>
                                                <span class="text-primary title" style="font-size: 25px; font-style: italic;">
                                                    {{ $ep->episode }}
                                                </span>
                                            </li>
                                        @endif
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
{{-- GHI BÌNH LUẬN --}}


    <form id="commentForm" method="POST" action="{{ route('comments.store') }}">
    <h3 class="form-title">Ghi Bình Luận</h3>
        @csrf
        <input type="hidden" name="movie_id" value="{{ $movie->id }}">
        <div class="form-group">
            <textarea name="content" class="form-control" rows="3" placeholder="Viết bình luận..."></textarea>
        </div>
        <button type="submit" class="btn btn-danger mt-2">Gửi</button>
    </form>
<div class="comments-list mt-4">


    <h3 class="comments-title">Bình Luận</h3>
    <div class="comments-container">
        @foreach ($comments as $comment)
            <div class="comment-item">
                <img 
                    src="{{ $comment->customer->avatar ? asset('uploads/avatar/' . $comment->customer->avatar) : asset('images/user/user.jpg') }}" 
                    alt="avatar" 
                    class="comment-avatar">
                <div class="comment-content">
                    <div class="comment-author">{{ $comment->customer->name }}</div>
                    <div class="comment-text">{{ $comment->content }}</div>
                    <div class="comment-time">{{ $comment->updated_at->format('d/m/Y H:i') }}</div>
                </div>
            </div>
        @endforeach
    </div>
</div>








                    </div>
                </div>
            </div>
        </section>
        @if ($movie->copyright == 1)
        <section class="container-fluid seasons">
            <div class="tab-content">
                <div id="episodes" class="tab-pane fade active show" role="tabpanel">
                    <div class="block-space">
                        <div class="row">
                            @foreach ($movie->episode as $key => $ep)
                                <div class="col-1-5 col-md-6 iq-mb-30">
                                    <div class="epi-box">
                                        <div class="epi-img position-relative">
                                            <img src="{{ asset('uploads/movie/' . $movie->image) }}" class="img-fluid img-zoom" alt="">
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
                                                <h6 class="epi-name text-white mb-0">Tập {{ $ep->episode }}</h6>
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
  

    @endif
    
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
                                                <x-imdb-rating :imdbRating="$hot->imdb_rating" />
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
<script>
    function showPopup() {
    document.getElementById('bookingPopup').style.display = 'flex';
}

function closePopup() {
    document.getElementById('bookingPopup').style.display = 'none';
}

</script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$.ajaxSetup({
    headers: {
        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
    }
});

$('#commentForm').on('submit', function (e) {
    e.preventDefault();
    const form = $(this);
    const content = form.find('textarea[name="content"]').val().trim();

    if (content === '') return;

    $.ajax({
        url: form.attr('action'),
        method: 'POST',
        data: form.serialize(),
        success: function (response) {
            if (response.success) {
                $('.comments-list').prepend(response.html);
                form[0].reset();
            } else {
                alert(response.message || 'Gửi thất bại.');
            }
        },
        error: function () {
            alert('Lỗi gửi bình luận. Vui lòng đăng nhập hoặc thử lại.');
        }
    });
});
</script>




    
        
@endsection
