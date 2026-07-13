import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    ),
  );

  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<void> setToken() async {
    final token = await storage.read(key: "token");

    if (token != null) {
      dio.options.headers["Authorization"] = "Bearer $token";
    }
  }
}