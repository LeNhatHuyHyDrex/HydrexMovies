@php
    $imdb = $imdbRating; // Điểm IMDb được truyền vào
    $maxStars = 5; // Số sao tối đa
    $fullStars = floor($imdb / 2); // Số sao đầy (Ví dụ: 7.5 => 3 sao đầy)
    $fractionStar = $imdb / 2 - $fullStars; // Phần sao còn lại (0.75 cho 7.5)
    
    // Làm tròn phần sao còn lại (0.25 -> 0.5, 0.75 -> 1, v.v.)
    $roundedFraction = $fractionStar >= 0.75 ? 1 : ($fractionStar >= 0.25 ? 0.5 : 0);
@endphp

<div class="d-flex align-items-center">
    <!-- Kiểm tra nếu không có IMDb (null hoặc 0) -->
    @if (!$imdb)
        <ul class="rating-stars p-0 m-0 list-inline d-flex align-items-center justify-content-left">
            <!-- Hiển thị 5 sao xám -->
            @for ($i = 0; $i < 5; $i++)
                <li>
                    <i class="fa fa-star" style="color: gray;" aria-hidden="true"></i>
                </li>
            @endfor
        </ul>
        <span class="text-white ml-2">N/A (lmdb)</span>
    @else
        <ul class="rating-stars p-0 m-0 list-inline d-flex align-items-center justify-content-left">
            <!-- Hiển thị sao đỏ đầy -->
            @for ($i = 0; $i < $fullStars; $i++)
                <li>
                    <i class="fa fa-star" style="color: red;" aria-hidden="true"></i>
                </li>
            @endfor

            <!-- Hiển thị sao nửa đỏ nếu có -->
            @if ($roundedFraction >= 0.5)
                <li>
                    <i class="fa fa-star-half" style="color: red;" aria-hidden="true"></i>
                </li>
            @endif
        </ul>
        <!-- Hiển thị điểm IMDb -->
        <span class="text-white ml-2" style="font-size: 16px; font-weight: bold;">{{ $imdb }} (lmdb)</span>
    @endif
</div>

<!-- CSS cho sao đỏ -->
<style>
    .rating-stars {
        display: inline-block;
        position: relative;
    }
    .rating-stars .star-item {
        position: relative;
        font-size: 18px; /* Tăng kích thước sao lên 18px */
        margin-right: 10px; /* Khoảng cách giữa các sao */
    }
    .rating-stars .fa-star {
        font-size: 18px; /* Tăng kích thước sao */
        margin-right: 10px;
    }
    .rating-stars .fa-star-half {
        font-size: 18px; /* Tăng kích thước sao nửa */
        margin-right: 10px;
    }
</style>
