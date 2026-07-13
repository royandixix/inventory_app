import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'pages/auth/login_page.dart';
import 'pages/dashboard/dashboard_page.dart';

import 'pages/category/category_page.dart';
import 'pages/category/add_category_page.dart';
import 'pages/category/edit_category_page.dart';

import 'pages/item/item_page.dart';
import 'pages/item/add_item_page.dart';
import 'pages/item/edit_item_page.dart';

void main() {
  runApp(const InventoryApp());
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Inventory App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),

      initialRoute: '/login',

      getPages: [
        GetPage(
          name: '/login',
          page: () => LoginPage(),
        ),

        GetPage(
          name: '/dashboard',
          page: () => const DashboardPage(),
        ),

        GetPage(
          name: '/category',
          page: () => CategoryPage(),
        ),

        GetPage(
          name: '/add-category',
          page: () => AddCategoryPage(),
        ),

        GetPage(
          name: '/edit-category',
          page: () => EditCategoryPage(),
        ),

        GetPage(
          name: '/item',
          page: () => ItemPage(),
        ),

        GetPage(
          name: '/add-item',
          page: () => AddItemPage(),
        ),

        GetPage(
          name: '/edit-item',
          page: () => EditItemPage(),
        ),
      ],
    );
  }
}