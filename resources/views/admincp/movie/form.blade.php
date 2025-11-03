@extends('layouts.app')
<style>
/* CSS cho nút bị vô hiệu hóa */
#submit-button:disabled {
    background-color: #ccc;
    cursor: not-allowed;
}

/* CSS cho nút khi được kích hoạt */
#submit-button {
    background-color: #28a745; /* Màu xanh của nút */
    cursor: pointer;
}

/* Sử dụng Flexbox để sắp xếp các checkbox thể loại */
.genre-checklist {
    display: flex;
    flex-wrap: wrap; /* Cho phép các checkbox xuống dòng khi hết không gian */
    gap: 10px; /* Khoảng cách giữa các checkbox */
}

/* Điều chỉnh mỗi checkbox genre nằm trong một cột */
.genre-checklist .form-check {
    flex: 1 0 16%; /* Mỗi checkbox chiếm khoảng 1/6 chiều rộng (16%) */
    max-width: 16%; /* Giới hạn chiều rộng tối đa của mỗi checkbox */
    box-sizing: border-box; /* Đảm bảo các phần tử không vượt ra ngoài container */
}

@media (max-width: 768px) {
    .genre-checklist .form-check {
        flex: 1 0 30%; /* Trên các màn hình nhỏ hơn, mỗi checkbox chiếm 30% chiều rộng */
    }
}

@media (max-width: 480px) {
    .genre-checklist .form-check {
        flex: 1 0 100%; /* Trên các màn hình rất nhỏ, mỗi checkbox chiếm 100% chiều rộng */
    }

}

</style>
@section('content')
    <div class="container">
        <div class="row justify-content-center" >
            <div class="col-md-12">
                <div class="card" id="form-input">
                    <a href="{{route('movie.index')}}" class="btn btn-primary" id="button-admin-phim">Liệt kê phim</a>
                    <div class="card-header">Quản lý phim</div>

                    <div class="card-body">
                        @if (session('status'))
                            <div class="alert alert-success" role="alert">
                                {{ session('status') }}
                            </div>
                        @endif

                        @if (!isset($movie))
                            {!! Form::open(['route' => 'movie.store', 'method' => 'POST', 'enctype'=>'multipart/form-data']) !!}
                        @else
                            {!! Form::open(['route' => ['movie.update', $movie->id], 'method' => 'PUT', 'enctype'=>'multipart/form-data']) !!}
                        @endif
                        <div class="form-group">
                            {!! Form::label('title', 'Title', []) !!}
                            {!! Form::text('title', isset($movie) ? $movie->title : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...',
                                'id' => 'slug',
                                'onkeyup' => 'ChangeToSlug()', 'required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('sotap', 'Số tập phim', []) !!}
                            {!! Form::text('sotap', isset($movie) ? $movie->sotap : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...','id' => 'slug_sotap','required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('thoiluong', 'Thời lượng phim', []) !!}
                            {!! Form::text('thoiluong', isset($movie) ? $movie->thoiluong : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...','required' => 'required',
                                'id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('Tên tiếng anh', 'Tên tiếng anh', []) !!}
                            {!! Form::text('name_eng', isset($movie) ? $movie->name_eng : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...',
                                'id' => 'slug','required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('trailer', 'Trailer', []) !!}
                            {!! Form::text('trailer', isset($movie) ? $movie->trailer : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...', 'id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('slug', 'Slug', []) !!}
                            {!! Form::text('slug', isset($movie) ? $movie->slug : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...',
                                'id' => 'convert_slug','required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('description', 'Description', []) !!}
                            {!! Form::textarea('description', isset($movie) ? $movie->description : '', [
                                'style' => 'resize:none',
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...',
                                'id' => 'description','required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('tags', 'Tags', []) !!}
                            {!! Form::textarea('tags', isset($movie) ? $movie->tags : '', [
                                'style' => 'resize:none',
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('active', 'Active', []) !!}
                            {!! Form::select('status', ['1' => 'Hiển thị', '0' => 'Không'], isset($movie) ? $movie->status : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('resolution', 'Resolution', []) !!}
                            {!! Form::select('resolution', ['0' => 'HD', '1' => 'FullHD', '2' => 'Trailer'], isset($movie) ? $movie->resolution : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('sub', 'Sub', []) !!}
                            {!! Form::select('sub', ['0' => 'Phụ đề', '1' => 'Thuyết minh'], isset($movie) ? $movie->resolution : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('Category', 'Category', []) !!}
                            {!! Form::select('category_id', $category, isset($movie) ? $movie->category_id : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('thuocphim', 'Phim Thuộc Thể Loại', []) !!}
                            {!! Form::select('thuocphim', ['phimle' => 'Phim Lẻ', 'phimbo' => 'Phim Bộ'], isset($movie) ? $movie->thuocphim : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('genre', 'Genre', ['class' => 'required']) !!}
                            <div class="genre-checklist">
                                @foreach ($list_genre as $key => $gen)
                                    <div class="form-check">
                                        {!! Form::checkbox('genre[]', $gen->id, isset($movie_genre) && $movie_genre->contains($gen->id), [
                                            'class' => 'form-check-input genre-checkbox', 
                                            'id' => 'genre_' . $gen->id
                                        ]) !!}
                                        {!! Form::label('genre_' . $gen->id, $gen->title, ['class' => 'form-check-label']) !!}
                                    </div>
                                @endforeach
                            </div>
                        </div>
                        
                        
                        <div class="form-group">
                            {!! Form::label('Country', 'Country', []) !!}
                            {!! Form::select('country_id', $country, isset($movie) ? $movie->country_id : '', [
                                'class' => 'form-control', 'id' => 'slug' ,'required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('Hot', 'Hot', []) !!}
                            {!! Form::select('phim_hot', ['1' => 'Có', '0' => 'Không'], isset($movie) ? $movie->phim_hot : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('Recommend', 'Recommend', []) !!}
                            {!! Form::select('movie_recommend', ['1' => 'Có', '0' => 'Không'], isset($movie) ? $movie->movie_recommend : '', [
                                'class' => 'form-control','id' => 'slug'
                            ]) !!}
                        </div>
                        
                        <div class="form-group">
                            {!! Form::label('Image', 'Image', []) !!}
                            {!! Form::file('image', ['class' => 'form-control-file', 'id' => 'image-file']) !!}
                        
                         
                            {!! Form::text('image_name', isset($movie) ? 'Tên ảnh: ' . $movie->image : '(Không cần điền) Tên ảnh: ', ['class' => 'form-control', 'id' => 'slug_tenimg', 'readonly' => 'readonly', 'placeholder' => 'Chọn ảnh']) !!}
                        
                            @if(isset($movie))
                                <img width="30%" src="{{asset('uploads/movie/'.$movie->image)}}">
                            @endif
                        </div>
                        <div class="form-group">
                            {!! Form::label('copyright', 'Copyright', []) !!}
                            {!! Form::select('copyright', ['1' => 'Có bản quyền', '0' => 'Không có bản quyền'], isset($movie) ? $movie->copyright : '', [
                                'class' => 'form-control', 'id' => 'slug'
                            ]) !!}
                        </div>
                        
                        
                        
                        
                        <div class="form-group">
                            {!! Form::label('Gói phim', 'Gói phim', []) !!}
                            {!! Form::select('package_id', $package, old('package_id', isset($movie) ? $movie->package_id : ''), ['class' => 'form-control','id' => 'slug']) !!}

                        </div>
                        @if (!isset($movie))
                        {!! Form::submit('Thêm dữ liệu', ['class' => 'btn btn-success', 'id' => 'submit-button', 'disabled' => 'disabled']) !!}
                        @else
                            {!! Form::submit('Cập nhật', ['class' => 'btn btn-success', 'id' => 'submit-button', 'disabled' => 'disabled']) !!}
                        @endif
                    



                        {!! Form::close() !!}
                    </div>
                </div>
               
            </div>
        </div>
    </div>
 
    
    

@endsection
