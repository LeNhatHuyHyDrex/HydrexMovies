<?php
namespace App\View\Components;

use Illuminate\View\Component;

class ImdbRating extends Component
{
    public $imdbRating;

    public function __construct($imdbRating)
    {
        $this->imdbRating = $imdbRating;
    }

    public function render()
    {
        return view('components.imdb-rating');
    }
}
