@extends('layouts.app')

@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">
            <!-- Card Container -->
            <div class="card" id="form-input">
                <div class="card-header">Quản lý vé của khách hàng</div>

                <div class="card-body">
                    @if ($tickets->isEmpty())
                        <p class="text-center">Không có vé nào được tìm thấy.</p>
                    @else
                        <table class="table" id="tablephim">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Tên khách hàng</th>
                                    <th>Phim</th>
                                    <th>Phòng</th>
                                    <th>Ngày đặt</th>
                                    <th>Ngày xem</th>
                                    <th>Khung giờ</th>
                                    <th>Giá tiền</th>
                                </tr>
                            </thead>
                            <tbody class="order_position">
                                @foreach ($tickets as $key => $ticket)
                                    <tr id="{{ $ticket->id }}">
                                        <td>{{ $key + 1 }}</td>
                                        <td>{{ $ticket->customer->name ?? 'Không xác định' }}</td>
                                        <td>{{ $ticket->movie->title ?? 'Không xác định' }}</td>
                                        <td>{{ $ticket->room->name ?? 'Không xác định' }}</td>
                                        <td>{{ $ticket->date_booked ?? 'Không xác định' }}</td>
                                        <td>{{ $ticket->date_to_watch ?? 'Không xác định' }}</td>
                                        <td>{{ isset($ticket->time_slots) ? implode(', ', json_decode($ticket->time_slots, true)) : 'Không xác định' }}</td>
                                        <td>{{ isset($ticket->price) ? number_format($ticket->price, 0, ',', '.') . ' đ' : 'Không xác định' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
