<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\CustomerRoom;
use App\Models\Movie;
use App\Models\Room;
use App\Models\User;

class TicketController extends Controller
{
    /**
     * Display a listing of the tickets.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
{
    $tickets = CustomerRoom::with(['customer', 'movie', 'room'])
        ->orderBy('date_to_watch', 'asc') // Sắp xếp theo ngày xem
        ->get();

    return view('admincp.customer_ticket.form', compact('tickets'));
}

    /**
     * Show the specified ticket.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        // Lấy thông tin chi tiết của một vé
        $ticket = CustomerRoom::with(['customer', 'movie', 'room'])->get();

        return view('admincp.customer_ticket.show', compact('ticket'));
    }

    /**
     * Remove the specified ticket from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        // Xóa vé từ cơ sở dữ liệu
        $ticket = CustomerRoom::findOrFail($id);
        $ticket->delete();

        return redirect()->route('tickets.index')->with('success', 'Vé đã được xóa thành công.');
    }
}
