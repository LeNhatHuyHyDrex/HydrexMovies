@extends('layouts.app')

@section('content')
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-12">
                <div class="card" id="form-input">
                    <div class="card-header">Danh sách thông báo</div>

                    <div class="card-body">
                        @if (session('status'))
                            <div class="alert alert-success" role="alert">
                                {{ session('status') }}
                            </div>
                        @endif

                        <a href="{{ route('notification.create') }}" class="btn btn-primary mb-3" id="button-admin-phim">Thêm thông báo mới</a>

                        <table class="table table-bordered" id="table-phim">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Tên</th>
                                    <th>Nội dung</th>
                                    <th>Ngày thông báo</th>
                                    <th>Ảnh</th>
                                    <th>Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($notifications as $notification)
                                    <tr>
                                        <td>{{ $notification->id }}</td>
                                        <td>{{ $notification->name }}</td>
                                        <td>{{ $notification->content }}</td>
                                        <td>{{ $notification->date }}</td>
                                        <td>
                                            @if ($notification->image)
                                                <img src="{{ asset('uploads/notifications/' . $notification->image) }}" width="100">
                                            @endif
                                        </td>
                                        <td>
                                            <a href="{{ route('notification.edit', $notification->id) }}" class="btn btn-warning">Sửa</a>
                                            <form action="{{ route('notification.destroy', $notification->id) }}" method="POST" style="display:inline-block;">
                                                @csrf
                                                @method('DELETE')
                                                <button type="submit" class="btn btn-danger">Xóa</button>
                                            </form>
                                        </td>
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