import 'package:get/get.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();

  var isLoading = false.obs;

  Future<bool> login(String email, String password) async {
    isLoading.value = true;

    bool success = await authService.login(email, password);

    isLoading.value = false;

    return success;
  }

  Future<void> logout() async {
    await authService.logout();
  }
}