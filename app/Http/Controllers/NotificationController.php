<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Notification;
use Carbon\Carbon;
use App\Events\NotificationCreated;
class NotificationController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth');
    }
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $notifications = Notification::all();
        return view('admincp.notification.index', compact('notifications'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('admincp.notification.form');
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
{
    $data = $request->all();
    $notification = new Notification();
    $notification->name = $data['name'];
    $notification->content = $data['content'];
    $notification->date = Carbon::now('Asia/Ho_Chi_Minh');

    if ($request->hasFile('image')) {
        $file = $request->file('image');
        $filename = time() . '_' . $file->getClientOriginalName();
        $file->move(public_path('uploads/notifications'), $filename);
        $notification->image = $filename;
    }

    $notification->save();

    event(new NotificationCreated($notification));

    return redirect()->route('notification.index');
}
    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        $notification = Notification::find($id);
        return view('admincp.notification.show', compact('notification'));
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $notification = Notification::find($id);
        return view('admincp.notification.form', compact('notification'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
{
    $data = $request->all();
    $notification = Notification::find($id);
    $notification->name = $data['name'];
    $notification->content = $data['content'];
    $notification->date = Carbon::now('Asia/Ho_Chi_Minh');

    if ($request->hasFile('image')) {
        $file = $request->file('image');
        $filename = time() . '_' . $file->getClientOriginalName();
        $file->move(public_path('uploads/notifications'), $filename);
        $notification->image = $filename;
    }

    $notification->save();

    return redirect()->route('notification.index');
}

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $notification = Notification::find($id);
        $notification->delete();
        return redirect()->route('notification.index');
    }
    public function markAsRead(Request $request)
{
    $notification = Notification::find($request->id);
    if ($notification) {
        $notification->is_read = true;
        $notification->save();
        return response()->json(['success' => true]);
    }
    return response()->json(['success' => false]);
}
}