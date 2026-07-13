<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\ItemRequest;
use App\Models\Item;
use Illuminate\Http\JsonResponse;

class ItemController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json(
            Item::with('category')->latest()->get()
        );
    }

    public function store(ItemRequest $request): JsonResponse
    {
        $item = Item::create($request->validated());

        return response()->json([
            'message' => 'Barang berhasil ditambahkan.',
            'data' => $item
        ], 201);
    }

    public function show(Item $item): JsonResponse
    {
        return response()->json(
            $item->load('category')
        );
    }

    public function update(ItemRequest $request, Item $item): JsonResponse
    {
        $item->update($request->validated());

        return response()->json([
            'message' => 'Barang berhasil diubah.',
            'data' => $item
        ]);
    }

    public function destroy(Item $item): JsonResponse
    {
        $item->delete();

        return response()->json([
            'message' => 'Barang berhasil dihapus.'
        ]);
    }
}