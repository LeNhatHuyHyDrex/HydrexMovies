@extends('layouts.app')

@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">

            <!-- Tìm kiếm -->
            <div class="mb-3">
                <input type="text" id="searchInput" class="form-control" placeholder="Tìm kiếm phim..." onkeyup="searchMovies()" style="margin-top: 10px; border-radius: 30px; padding: 10px; background: linear-gradient(to right, rgba(127, 0, 255, 0.6), rgba(15, 91, 232, 0.6)); border: 3px solid; border-color: rgba(255, 232, 232, 0.65); box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);">
                <style>
                    #searchInput::placeholder, #searchInput {
                        color: white;
                    }
                </style>
            </div>

            <!-- Bảng phim -->
            <table class="table" id="table-phim">
                <thead>
                    <tr>
                        <th scope="col" onclick="sortTable()"><span id="sortArrow">↓</span></th>
                        <th scope="col">Tên Phim</th>
                        <th scope="col">Ảnh Phim</th>
                        <th scope="col">Bình luận</th>
                    </tr>
                </thead>
                <tbody id="movieList">
                    @foreach ($list_movie as $key => $movie)
                        <tr class="movie-row" data-id="{{ $key }}" data-title="{{ $movie->title }}">
                            <th scope="row">{{ $key }}</th>
                            <td>{{ $movie->title }}</td>
                            <td><img width="30%" src="{{ asset('uploads/movie/' . $movie->image) }}" alt="{{ $movie->title }}"></td>
                            <td class="text-center align-middle">
                            <button 
                                id="button-admin"
                                class="btn btn-primary" 
                                onclick="toggleComments('{{ $key }}')"
                                onmouseover="this.style.transform='scale(1.1)'; this.style.boxShadow='0 4px 8px rgba(0, 0, 0, 0.2)';"
                                onmouseout="this.style.transform='scale(1)'; this.style.boxShadow='none';">
                                Bình luận
                            </button>

                            </td>
                        </tr>
                        <tr class="comment-row" id="comments-{{ $key }}" style="display: none;">
                            <td colspan="4" style="padding: 0;">
                                <div class="comments-container-wrapper d-flex justify-content-center">
                                <div class="comments-container">
                                    @if ($movie->comments->isEmpty())
                                        <div class="no-comments-message">Không có bình luận</div>
                                    @else
                                        @foreach ($movie->comments as $comment)
                                        <div id="comment-{{ $comment->id }}" class="comment-box">
                                            <img src="{{ $comment->customer->avatar ? asset('uploads/avatar/' . $comment->customer->avatar) : asset('images/user/user.jpg') }}" class="comment-avatar">
                                            <div class="comment-info">
                                                <div class="comment-name">{{ $comment->customer->name }}</div>
                                                <div class="comment-text">{{ $comment->content }}</div>
                                                <div class="comment-time-delete d-flex justify-content-between align-items-center">
                                                    <span class="comment-time">{{ $comment->updated_at->format('d/m/Y H:i') }}</span>
                                                    <form action="{{ route('comment.destroy', $comment->id) }}" method="POST" class="delete-comment-form" data-id="{{ $comment->id }}" onsubmit="return false;">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="button" class="btn btn-danger btn-sm" onclick="deleteComment({{ $comment->id }})">Xóa</button>
                                                    </form>
                                                </div>
                                                <div class="comment-sentiment">
                                                    @if ($comment->sentiment == 1)
                                                        <i class="fas fa-smile text-success" title="Tích cực"></i>
                                                    @elseif ($comment->sentiment == 0)
                                                        <i class="fas fa-frown text-danger" title="Tiêu cực"></i>
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                        @endforeach
                                    @endif
                                </div>

                                </div>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- CSS -->
<style>
.comment-info {
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 5px;
    min-width: 0;
    text-align: left;
}

.comments-container {
    max-height: 300px;
    overflow-y: auto;
    display: flex;
    flex-direction: column;
    gap: 15px;
    max-width: 100%;
    width: 100%;
    padding: 20px;
    background-color: #3a0000; /* đỏ đậm hơn */
    border-radius: 10px;
    box-shadow: 0 0 12px rgba(255, 255, 255, 0.1);
}
.no-comments-message {
    color: white;
    text-align: center;
    font-style: italic;
    font-size: 16px;
    padding: 30px 0;
    width: 100%;
}
.comment-box {
    display: flex;
    gap: 20px;
    background-color: #5a0000;
    color: white;
    padding: 15px;
    border-radius: 10px;
    box-shadow: 0 0 12px rgba(255, 255, 255, 0.2);
    overflow-wrap: break-word;
    word-wrap: break-word;
    width: 100%;
    box-sizing: border-box;
    white-space: normal;
}

.comment-text {
    word-wrap: break-word;
    white-space: normal;
    overflow-wrap: break-word;
}

.comment-avatar {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    object-fit: cover;
    background-color: #ccc;
}

table#table-phim {
    width: 100%;
    border-collapse: collapse;
}

table#table-phim th, table#table-phim td {
    text-align: center;
    vertical-align: middle;
    padding: 10px;
}
.comment-box {
    position: relative;
    padding-left: 30px; /* Để tránh icon đè lên nội dung */
}

.comment-sentiment {
    position: absolute;
    top: 5px;
    left: 5px;
    font-size: 18px;
}
</style>

<!-- JavaScript -->
<script>
var ascending = false;

function searchMovies() {
    var input = document.getElementById("searchInput").value.toLowerCase();
    var rows = document.querySelectorAll(".movie-row");

    rows.forEach(function(row) {
        var title = row.getAttribute("data-title").toLowerCase();
        if (title.indexOf(input) !== -1) {
            row.style.display = "";
            var key = row.getAttribute("data-id");
            document.getElementById("comments-" + key).style.display = "none";
        } else {
            row.style.display = "none";
            var key = row.getAttribute("data-id");
            document.getElementById("comments-" + key).style.display = "none";
        }
    });
}

function sortTable() {
    var moviePairs = [];

    document.querySelectorAll('.movie-row').forEach(function(row) {
        var key = row.getAttribute("data-id");
        var commentRow = document.getElementById("comments-" + key);
        if (commentRow) {
            moviePairs.push({ movie: row, comment: commentRow });
        }
    });

    if (ascending) {
        moviePairs.sort((a, b) => parseInt(a.movie.getAttribute("data-id")) - parseInt(b.movie.getAttribute("data-id")));
        document.getElementById("sortArrow").innerText = "↓";
    } else {
        moviePairs.sort((a, b) => parseInt(b.movie.getAttribute("data-id")) - parseInt(a.movie.getAttribute("data-id")));
        document.getElementById("sortArrow").innerText = "↑";
    }

    var tbody = document.getElementById("movieList");
    moviePairs.forEach(pair => {
        tbody.appendChild(pair.movie);
        tbody.appendChild(pair.comment);
    });

    ascending = !ascending;
}

function toggleComments(key) {
    var commentsRow = document.getElementById('comments-' + key);
    commentsRow.style.display = commentsRow.style.display === 'none' ? 'table-row' : 'none';
}

function deleteComment(commentId) {
    if (confirm("Bạn có chắc chắn muốn xóa bình luận này?")) {
        var form = document.querySelector(`form[data-id="${commentId}"]`);
        var url = form.action;

        fetch(url, {
            method: 'DELETE',
            headers: {
                'Content-Type': 'application/json',
                'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
            }
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                document.querySelector(`#comment-${commentId}`).remove();
            } else {
                alert(data.message || 'Có lỗi xảy ra khi xóa bình luận.');
            }
        })
        .catch(error => {
            console.error('Lỗi:', error);
            alert('Có lỗi xảy ra khi xóa bình luận.');
        });
    }
}
</script>
@endsection
