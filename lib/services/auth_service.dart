import 'package:dio/dio.dart';

// AUTHSERCVICE
class AuthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://195.88.211.177:5020/api/auth',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // Register user
  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String password,
    required int kelasId,
  }) async {
    try {
      final response = await _dio.post(
        '/register',
        data: {
          "nama": name,
          "email": email,
          "password": password,
          "kelas_id": kelasId,
        },
      );

      return {"success": true, "message": response.data['pesan']};
    } on DioException catch (e) {
      return {
        "success": false,
        "message":
            e.response?.data['pesan'] ?? "Terjadi kesalahan saat registrasi.",
      };
    }
  }

  // Login user
  Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {"email": email, "password": password},
      );

      return {
        "success": true,
        "message": response.data['pesan'],
        "data_user": response.data['user'],
      };
    } on DioException catch (e) {
      return {
        "success": false,
        "message":
            e.response?.data['pesan'] ??
            "Login gagal. Periksa email dan password Anda.",
      };
    }
  }
}
