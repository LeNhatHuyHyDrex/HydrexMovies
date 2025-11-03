<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Room;

class RoomController extends Controller
{
    /**
     * Show the form to create a new room.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $rooms = Room::all();
        return view('admincp.rooms_customers.form', compact('rooms'));
    }

    /**
     * Store a newly created room in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price_room' => 'required|numeric|min:0', 
        ]);
    
        Room::create([
            'name' => $validated['name'],
            'description' => $validated['description'],
            'price_room' => $validated['price_room'], 
        ]);
    
        return redirect()->route('rooms.create')->with('success', 'Phòng đã được thêm thành công.');
    }
    

    /**
     * Update the specified room in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price_room' => 'required|numeric|min:0', 
        ]);
    
      
        $room = Room::findOrFail($id);
    

        $room->update([
            'name' => $validated['name'],
            'description' => $validated['description'],
            'price_room' => $validated['price_room'], 
        ]);
        return redirect()->route('rooms.create')->with('success', 'Phòng đã được cập nhật thành công.');
    }
    public function edit($id)
{
    $room = Room::findOrFail($id); // Lấy thông tin phòng cần chỉnh sửa
    $rooms = Room::all(); // Lấy danh sách tất cả các phòng
    return view('admincp.rooms_customers.form', compact('room', 'rooms'));
}

    /**
     * Remove the specified room from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $room = Room::findOrFail($id);
        $room->delete();

        return redirect()->route('rooms.create')->with('success', 'Phòng đã được xóa thành công.');
    }

}
