@extends('layouts.app')

@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">
            
            <!-- Tìm kiếm và nút sắp xếp -->
            <div class="mb-3">
                <input type="text" id="searchInput" class="form-control" placeholder="Tìm kiếm phim..." onkeyup="searchMovies()" style="margin-top: 10px; border-radius: 30px; padding: 10px; background: linear-gradient(to right, rgba(127, 0, 255, 0.6), rgba(15, 91, 232, 0.6)); border: 3px solid; border-color: rgba(255, 232, 232, 0.65); box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);" />
                    <style>
                        #searchInput::placeholder {
                            color: white; /* Đổi màu chữ placeholder thành màu trắng */
                        }
                        #searchInput{
                            color: white; /* Đổi màu chữ placeholder thành màu trắng */
                        }
                    </style>

             </div>
            

            <!-- Bảng chính -->
            <table class="table" id="table-phim">
                <thead>
                    <tr>
                        <!-- Mũi tên sẽ mặc định là mũi tên xuống (sắp xếp giảm dần) -->
                        <th scope="col" onclick="sortTable()">
                            <span id="sortArrow">↓</span> <!-- Mũi tên xuống ngay từ đầu -->
                        </th>
                        <th scope="col">Tên Phim</th>
                        <th scope="col">Ảnh Phim</th>
                        <th scope="col">Manage</th>
                    </tr>
                </thead>
                <tbody id="movieList">
                    @foreach ($list_movie as $key => $movie)
                    <tr class="movie-row" data-id="{{ $key }}" data-title="{{ $movie->title }}">
                        <th scope="row">{{ $key }}</th>
                        <td>{{ $movie->title }}</td>
                        <td><img width="30%" src="{{ asset('uploads/movie/' . $movie->image) }}" alt="{{ $movie->title }}"></td>
                        <td style="text-align: center; vertical-align: middle;">
                            <button 
                                id="button-admin"
                                class="btn btn-primary" 
                                onclick="toggleEpisodes('{{ $key }}')"
                                onmouseover="this.style.transform='scale(1.1)'; this.style.boxShadow='0 4px 8px rgba(0, 0, 0, 0.2)';"
                                onmouseout="this.style.transform='scale(1)'; this.style.boxShadow='none';">
                                Liệt Kê
                            </button>
                        </td>
                    </tr>
                    <!-- Bảng chi tiết sẽ hiển thị khi bấm Liệt Kê -->
                    <tr id="episodes-{{ $key }}" style="display: none;">
                        <td colspan="4">
                            <table class="table" id="table-phim">
                                <thead>
                                    <tr>
                                        <th scope="col">#</th>
                                        <th scope="col">{{ $movie->title }}</th>
                                        <th scope="col">Tập Phim</th>
                                        <th scope="col">Link Phim</th>
                                        <th scope="col">Manage</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach ($movie->episodes as $episodeKey => $episode)
                                    <tr>
                                        <th scope="row">{{ $episodeKey }}</th>
                                        <td><img width="30%" src="{{ asset('uploads/movie/' . $movie->image) }}" alt="{{ $movie->title }}"></td>
                                        <td style="text-align: center; vertical-align: middle;">{{ $episode->episode }}</td>
                                        <td style="text-align: center; vertical-align: middle;">
                                            <button class="btn btn-primary" onclick="showVideo('{{ $key }}-{{ $episodeKey }}', '{{ $episode->linkphim }}')">View</button>
                                            <div id="video-{{ $key }}-{{ $episodeKey }}" style="display: none;"></div>
                                        </td>
                                        <td style="text-align: center; vertical-align: middle;">
                                            {!! Form::open([
                                                'method' => 'DELETE',
                                                'route' => ['episode.destroy', $episode->id],
                                                'onsubmit' => 'return confirm("Bạn có muốn xóa ?")',
                                            ]) !!}
                                            {!! Form::submit('Xóa', ['class' => 'btn btn-danger']) !!}
                                            {!! Form::close() !!}
                                        </td>
                                        <td style="text-align: center; vertical-align: middle;">
                                            <a href="{{ route('episode.edit', $episode->id) }}" class="btn btn-warning">Sửa</a>
                                        </td>
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </td>
                    </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
    var ascending = false; // Khởi tạo mặc định là giảm dần (descending)

    // Hàm tìm kiếm phim
    function searchMovies() {
        var input = document.getElementById("searchInput").value.toLowerCase();
        var rows = document.querySelectorAll(".movie-row");

        rows.forEach(function(row) {
            var title = row.getAttribute("data-title").toLowerCase();
            if (title.indexOf(input) !== -1) {
                row.style.display = "";
            } else {
                row.style.display = "none";
            }
        });
    }

    // Hàm sắp xếp phim theo ID (mặc định là giảm dần)
    function sortTable() {
        var rows = Array.from(document.querySelectorAll(".movie-row"));
        var sortedRows;

        if (ascending) {
            // Sắp xếp từ nhỏ đến lớn
            sortedRows = rows.sort(function(a, b) {
                var aId = parseInt(a.getAttribute("data-id"));
                var bId = parseInt(b.getAttribute("data-id"));
                return aId - bId; // Từ nhỏ đến lớn
            });
            document.getElementById("sortArrow").innerText = "↓"; // Hiển thị mũi tên lên
        } else {
            // Sắp xếp từ lớn đến nhỏ
            sortedRows = rows.sort(function(a, b) {
                var aId = parseInt(a.getAttribute("data-id"));
                var bId = parseInt(b.getAttribute("data-id"));
                return bId - aId; // Từ lớn đến nhỏ
            });
            document.getElementById("sortArrow").innerText = "↑"; // Hiển thị mũi tên xuống
        }

        // Thêm các dòng đã sắp xếp lại vào bảng
        var tbody = document.getElementById("movieList");
        sortedRows.forEach(function(row) {
            tbody.appendChild(row);
        });

        // Đảo ngược trạng thái sắp xếp
        ascending = !ascending;
    }

    // Hàm toggle hiển thị bảng chi tiết phim
    function toggleEpisodes(key) {
        var episodesRow = document.getElementById('episodes-' + key);
        if (episodesRow.style.display === 'none') {
            episodesRow.style.display = 'table-row';
        } else {
            episodesRow.style.display = 'none';
        }
    }

    // Hàm hiển thị video
    function showVideo(key, linkphim) {
        var videoDiv = document.getElementById('video-' + key);
        if (videoDiv.style.display === 'none') {
            videoDiv.style.display = 'block';
            videoDiv.innerHTML = linkphim;
        } else {
            videoDiv.style.display = 'none';
            videoDiv.innerHTML = '';
        }
    }
</script>
@endsection
