import 'package:dio/dio.dart';

class UnlockService {
  static const String baseUrl =
      'http://192.168.0.106:5000'; // Pastikan IP dan port benar

  final Dio _dio = Dio();

  // Fungsi untuk membuka progress berdasarkan userId dan pulauId
  Future<Map<String, dynamic>> unlockProgress(int userId, int pulauId) async {
    try {
      print(
        "$baseUrl/api/user/progress/users/$userId/auto-unlock-provinsi/$pulauId",
      );

      // Kirim permintaan GET untuk membuka progress untuk user dan pulau tertentu
      final response = await _dio.get(
        '$baseUrl/api/user/progress/users/$userId/auto-unlock-provinsi/$pulauId',
      );
      // Cek status response apakah berhasil
      if (response.statusCode == 200) {
        // Pastikan format data yang diterima sesuai
        String message = response.data['message'] ?? 'No message available';
        return {"success": true, "message": message};
      } else {
        return {"success": false, "message": "Gagal membuka progress!"};
      }
    } catch (e) {
      // Menangani kesalahan jika ada
      return {"success": false, "message": e.toString()};
    }
  }
}
