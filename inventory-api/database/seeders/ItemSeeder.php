<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Item;

class ItemSeeder extends Seeder
{
    public function run(): void
    {
        Item::insert([
            [
                'category_id'=>1,
                'name'=>'Laptop ASUS ROG',
                'stock'=>15,
                'price'=>18000000,
                'description'=>'Laptop Gaming',
            ],
            [
                'category_id'=>1,
                'name'=>'Mouse Logitech',
                'stock'=>50,
                'price'=>250000,
                'description'=>'Mouse Wireless',
            ],
            [
                'category_id'=>2,
                'name'=>'Meja Kantor',
                'stock'=>8,
                'price'=>1500000,
                'description'=>'Meja Kayu',
            ],
            [
                'category_id'=>3,
                'name'=>'Pulpen Pilot',
                'stock'=>120,
                'price'=>6000,
                'description'=>'ATK',
            ],
            [
                'category_id'=>4,
                'name'=>'Indomie Goreng',
                'stock'=>200,
                'price'=>3500,
                'description'=>'Makanan',
            ],
            [
                'category_id'=>5,
                'name'=>'Aqua 600ml',
                'stock'=>300,
                'price'=>4000,
                'description'=>'Air Mineral',
            ]
        ]);
    }
}