import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api_service.dart';

class AuthService {
  final ApiService api = ApiService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<bool> login(String email, String password) async {
    try {
      final response = await api.dio.post(
        "/auth/login",
        data: {
          "email": email,
          "password": password,
        },
      );

      print("STATUS : ${response.statusCode}");
      print("DATA : ${response.data}");

      if (response.statusCode == 200 &&
          response.data["success"] == true) {
        await storage.write(
          key: "token",
          value: response.data["token"],
        );

        return true;
      }

      return false;
    } on DioException catch (e) {
      print("DIO ERROR");
      print(e.response?.statusCode);
      print(e.response?.data);
      return false;
    } catch (e) {
      print("ERROR");
      print(e);
      return false;
    }
  }

  Future<void> logout() async {
    await api.setToken();
    await api.dio.post("/auth/logout");
    await storage.delete(key: "token");
  }

  Future<String?> getToken() async {
    return await storage.read(key: "token");
  }
}