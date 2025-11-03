@extends('layouts.app')

@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">
            <!-- Form for Adding Room -->
            <div class="card" id="form-input">
                <div class="card-header">Quản lý phòng</div>

                <div class="card-body">
                    @if (session('status'))
                        <div class="alert alert-success" role="alert">
                            {{ session('status') }}
                        </div>
                    @endif

                    @if (isset($room))
                    {!! Form::open(['route' => ['rooms.update', $room->id], 'method' => 'PUT']) !!}
                    @else
                        {!! Form::open(['route' => 'rooms.store', 'method' => 'POST']) !!}
                    @endif
                    <div class="form-group">
                        {!! Form::label('name', 'Tên phòng', []) !!}
                        {!! Form::text('name', isset($room) ? $room->name : '', [
                            'class' => 'form-control',
                            'placeholder' => 'Nhập tên phòng...',
                            'id' => 'slug', 
                            'required'
                        ]) !!}
                    </div>

                    <div class="form-group">
                        {!! Form::label('price_room', 'Giá phòng', []) !!}
                        {!! Form::text('price_room', isset($room) ? $room->price_room : '', [
                            'class' => 'form-control',
                            'placeholder' => 'Nhập giá phòng...',
                            'id' => 'slug_sotap', 
                            'required'
                        ]) !!}
                    </div>
                    
 
                    <div class="form-group">
                        {!! Form::label('description', 'Mô tả', []) !!}
                        {!! Form::textarea('description', isset($room) ? $room->description : '', [
                            'class' => 'form-control',
                            'style' => 'resize:none',
                            'placeholder' => 'Nhập mô tả...',
                            'id' => 'description', 
                            'required'
                        ]) !!}
                    </div>

                    @if(!isset($room))
                        {!! Form::submit('Thêm phòng', ['class' => 'btn btn-success', 'id' => 'submit-button']) !!}
                    @else
                        {!! Form::submit('Cập nhật', ['class' => 'btn btn-success', 'id' => 'submit-button']) !!}
                    @endif

                    {!! Form::close() !!}
                </div>
            </div>

            <!-- Table for Listing Rooms -->
            <div class="card" id="form-input">
                <div class="card-header">Danh sách phòng</div>

                <div class="card-body">
                    <table class="table" id="tablephim">
                        <thead>
                            <tr>
                                <th scope="col">#</th>
                                <th scope="col">Tên phòng</th>
                                <th scope="col">Mô tả</th>
                                <th scope="col">Giá phòng</th>
                                <th scope="col">Quản lý</th>
                            </tr>
                        </thead>
                        <tbody class="order_position">
                            @foreach ($rooms as $key => $room)
                                <tr id="{{ $room->id }}">
                                    <th scope="row">{{ $key + 1 }}</th>
                                    <td>{{ $room->name }}</td>
                                    <td>{{ $room->description }}</td>
                                    <td>{{ number_format($room->price_room, 0, ',', '.') }} đ</td>

                                    <td>
                                        <div class="btn-group">
                                            <a href="{{ route('rooms.edit', $room->id) }}" class="btn btn-warning btn-sm">Sửa</a>
                                            {!! Form::open([
                                                'method' => 'DELETE',
                                                'route' => ['rooms.destroy', $room->id],
                                                'onsubmit' => 'return confirm("Bạn có chắc muốn xóa phòng này?")',
                                                'style' => 'display:inline-block'
                                            ]) !!}
                                            {!! Form::submit('Xóa', ['class' => 'btn btn-danger btn-sm']) !!}
                                            {!! Form::close() !!}
                                        </div>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</div>
@endsection
