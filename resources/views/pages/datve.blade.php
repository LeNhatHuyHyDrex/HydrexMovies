@extends('layout')

@section('content')
<div class="main-content">
    <div class="container">
        @if (isset($movie) && $movie)
            <h1 class="trending-text list-inline big-title text-uppercase mt-0">Đặt vé xem phim: {{ $movie->title }}</h1>
            
      
            @if (session('message'))
                <div class="alert alert-info">
                    {{ session('message') }}
                </div>
            @endif
            
            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul>
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif
    
    
            <form action="{{ route('datve.store', $movie->id) }}" method="POST" id="bookingForm">
                @csrf
                <div class="form-group">
                    <label for="date">Chọn ngày:</label>
                    <select name="date_to_watch" class="form-control" required>
                        @foreach ($availableDates as $date)
                            <option value="{{ $date }}">{{ $date }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="form-group">
                    <label for="room">Chọn phòng:</label>
                    <select name="room_id" class="form-control" required id="roomSelect">
                        @foreach ($rooms as $room)
                            <option value="{{ $room->id }}" data-price="{{ $room->price_room }}">
                                {{ $room->name }} - {{ number_format($room->price_room, 0, ',', '.') }} đ ({{ $room->description }})
                            </option>
                        @endforeach
                    </select>
                    <input type="hidden" id="roomPrice" value="{{ $rooms->first()->price_room ?? 0 }}">
                </div>
                
                <div class="form-group">
                    <label>Chọn khung giờ:</label>
                    <div>
                        @foreach (['7h-9h', '9h30-11h30', '13h-15h', '15h30-17h30', '18h-20h', '20h30-22h30'] as $slot)
                            <div>
                                <input type="checkbox" name="time_slots[]" value="{{ $slot }}" id="slot-{{ $slot }}" class="time-slot"
                                       @if(in_array($slot, $bookedSlots)) disabled @endif>
                                <label for="slot-{{ $slot }}" @if(in_array($slot, $bookedSlots)) style="color: rgb(221, 221, 221);" @endif>
                                    {{ $slot }} @if(in_array($slot, $bookedSlots)) (Đã đặt) @endif
                                </label>
                            </div>
                        @endforeach
                    </div>
                </div>
                <div class="form-group">
                    <label for="price">Tổng giá tiền:</label>
                    <input type="text" id="totalPrice" class="form-control" readonly value="0">
                </div>
                <button type="button" class="btn btn-primary" id="paymentButton">Xác nhận đặt vé</button>
            </form>
        @else
            <p>Không tìm thấy thông tin phim.</p>
        @endif

        <div class="address-section mt-5">
            <h2 class="text-center font-weight-bold" style="color: #d2d2d2;">
                Địa chỉ HydrexMovies để xem phim trực tiếp
            </h2>
            <p class="text-center" style="font-size: 18px; color: #cce93b;">
                (85/5 Lạc Long Quân, Liên Chiểu, Đà Nẵng)
            </p>
            <div class="text-center">
                <img src="{{ asset('images/diachi.png') }}" alt="Địa chỉ HydrexMovies" style="max-width: 100%; height: auto; border-radius: 10px;">
            </div>
        </div>
    </div>
</div>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        const timeSlots = document.querySelectorAll('.time-slot');
        const totalPriceInput = document.getElementById('totalPrice');
        const roomSelect = document.getElementById('roomSelect');
        const roomPriceInput = document.getElementById('roomPrice');

     
        roomSelect.addEventListener('change', function () {
            const selectedOption = roomSelect.options[roomSelect.selectedIndex];
            const pricePerSlot = parseFloat(selectedOption.getAttribute('data-price')) || 0;
            roomPriceInput.value = pricePerSlot; 

        
            updateTotalPrice();
        });


        function updateTotalPrice() {
            const pricePerSlot = parseFloat(roomPriceInput.value) || 0;
            let total = 0;
            timeSlots.forEach(slot => {
                if (slot.checked) {
                    total += pricePerSlot;
                }
            });
            totalPriceInput.value = total.toLocaleString('vi-VN') + ' đ'; 
        }

        // Cập nhật tổng giá tiền khi chọn khung giờ
        timeSlots.forEach(slot => {
            slot.addEventListener('change', updateTotalPrice);
        });

        // Khi bấm nút thanh toán, hiển thị confirm box
        document.getElementById('paymentButton').addEventListener('click', function () {
            const totalPrice = totalPriceInput.value;

            const isConfirmed = window.confirm(`Bạn chắc chắn thanh toán với số tiền ${totalPrice}?`);


            if (isConfirmed) {
                document.getElementById('bookingForm').submit();
            }
        });
    });
</script>
@endsection
