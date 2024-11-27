@extends('layouts.app')

@section('content')
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-12">
                <div class="card" id="form-input">
                    <div class="card-header">Quản lý thông báo</div>

                    <div class="card-body">
                        @if (session('status'))
                            <div class="alert alert-success" role="alert">
                                {{ session('status') }}
                            </div>
                        @endif

                        @if (!isset($notification))
                            {!! Form::open(['route' => 'notification.store', 'method' => 'POST', 'enctype' => 'multipart/form-data']) !!}
                        @else
                            {!! Form::open(['route' => ['notification.update', $notification->id], 'method' => 'PUT', 'enctype' => 'multipart/form-data']) !!}
                        @endif

                        <div class="form-group">
                            {!! Form::label('name', 'Name', []) !!}
                            {!! Form::text('name', isset($notification) ? $notification->name : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...','id' => 'slug', 'required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('content', 'Content', []) !!}
                            {!! Form::textarea('content', isset($notification) ? $notification->content : '', [
                                'class' => 'form-control',
                                'placeholder' => 'Nhập vào dữ liệu...','id' => 'slug', 'required' => 'required'
                            ]) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('image', 'Image', []) !!}
                            {!! Form::file('image', ['class' => 'form-control-file']) !!}
                            @if (isset($notification) && $notification->image)
                                <img src="{{ asset('uploads/notifications/' . $notification->image) }}" width="100">
                            @endif
                        </div>

                        @if (!isset($notification))
                            {!! Form::submit('Thêm dữ liệu', ['class' => 'btn btn-success','id' => 'submit-button', 'disabled' => 'disabled']) !!}
                        @else
                            {!! Form::submit('Cập nhật', ['class' => 'btn btn-success','id' => 'submit-button', 'disabled' => 'disabled']) !!}
                        @endif

                        {!! Form::close() !!}
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection