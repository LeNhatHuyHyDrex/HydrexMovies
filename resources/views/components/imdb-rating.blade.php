@php
    $imdb = $imdbRating;
    $maxStars = 5; 
    $fullStars = floor($imdb / 2);
    $fractionStar = $imdb / 2 - $fullStars; 
    
    
    $roundedFraction = $fractionStar >= 0.75 ? 1 : ($fractionStar >= 0.25 ? 0.5 : 0);
@endphp

<div class="d-flex align-items-center">

    @if (!$imdb)
        <ul class="rating-stars p-0 m-0 list-inline d-flex align-items-center justify-content-left">
      
            @for ($i = 0; $i < 5; $i++)
                <li>
                    <i class="fa fa-star" style="color: gray;" aria-hidden="true"></i>
                </li>
            @endfor
        </ul>
        <span class="text-white ml-2" style="font-size: 16px; font-weight: bold;">N/A </span>
    @else
        <ul class="rating-stars p-0 m-0 list-inline d-flex align-items-center justify-content-left">
       
            @for ($i = 0; $i < $fullStars; $i++)
                <li>
                    <i class="fa fa-star" style="color: red;" aria-hidden="true"></i>
                </li>
            @endfor

            @if ($roundedFraction >= 0.5)
                <li>
                    <i class="fa fa-star-half" style="color: red;" aria-hidden="true"></i>
                </li>
            @endif
        </ul>
        <span class="text-white ml-2" style="font-size: 16px; font-weight: bold;">{{ $imdb }} </span>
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
        font-size: 18px; 
        margin-right: 10px; 
    }
    .rating-stars .fa-star {
        font-size: 18px; 
        margin-right: 10px;
    }
    .rating-stars .fa-star-half {
        font-size: 18px; 
        margin-right: 10px;
    }
</style>
