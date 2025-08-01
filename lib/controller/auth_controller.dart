import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/dashboard/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String password,
    required int kelasId,
  }) async {
    return await _authService.registerUser(
      name: name,
      email: email,
      password: password,
      kelasId: kelasId,
    );
  }

  Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    final result = await _authService.loginUser(
      email: email,
      password: password,
    );

    // ✅ Jika login berhasil, simpan user_id dan kelas_id ke SharedPreferences
    if (result['success']) {
      final user = result['data_user'];
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('user_id', user['id']);
      await prefs.setInt('kelas_id', user['kelas_id']);
      await prefs.setString('nama', user['nama']);
      await prefs.setString('email', user['email']);
    }

    return result;
  }

  /// Optional: Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
    Get.offAllNamed('/login'); // Ganti dengan halaman login kamu
  }
}
