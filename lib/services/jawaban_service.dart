import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JawabanService {
  static const baseUrl = 'http://195.88.211.177:5020';
  final Dio _dio = Dio();

  Future<Map<String, dynamic>> submitJawaban({
    required int soalId,
    required String jawaban,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final userId = prefs.getInt('user_id');
      if (userId == null) throw Exception("User belum login");
      final response = await _dio.post(
        '$baseUrl/api/jawab/',
        data: {'user_id': userId, 'soal_id': soalId, 'jawaban': jawaban},
      );

      return response.data;
    } catch (e) {
      throw Exception('Gagal submit jawaban: $e');
    }
  }
}
