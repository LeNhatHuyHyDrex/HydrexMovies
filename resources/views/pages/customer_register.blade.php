@extends('layout')
@section('content')

    <!-- MainContent -->
    <div class="main-content">
        <div class="container">
        <form method="POST" action="{{route('insert-customer')}}">
            @csrf
            <div class="form-group">
                <label for="exampleInputEmail1">Name</label>
                <input type="text" name="name" required class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Enter...">
               
              </div>
            <div class="form-group">
              <label for="exampleInputEmail1">Email address</label>
              <input type="email" name="email" required class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Enter...">
              
            </div>
            <div class="form-group">
              <label for="exampleInputPassword1">Password</label>
              <input type="password" name="password" required class="form-control" id="exampleInputPassword1" placeholder="Password">
            </div>
            <div class="form-group">
                <button type="submit" class="btn btn-primary">Register</button>
            </div>
            <div class="form-group">
                you have an account<a href="{{route('customer-login')}}" class="text-primary ml-2">Login</a>
            </div>
          </form>
        
        </div> 
    </div>
    <div id="tvshows-slider">
        @foreach ($phimhot as $key => $hot) 
        <div>
            <a href="{{ route('movie', ['slug' => $hot->slug]) }}">
                <div class="shows-img" style=" overflow: hidden; position: relative;">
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
                            <span class="text-white">{{ $hot->thoiluong }} min</span>
                        </div>
                    </div>
                </div>
            </a>
        </div>
        @endforeach
    </div>
@endsection
