<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddDateToWatchToCustomerRoomsTable extends Migration
{
    public function up()
    {
        Schema::table('customer_rooms', function (Blueprint $table) {
            $table->date('date_to_watch')->nullable()->after('date_booked');
        });
    }

    public function down()
    {
        Schema::table('customer_rooms', function (Blueprint $table) {
            $table->dropColumn('date_to_watch');
        });
    }
}
