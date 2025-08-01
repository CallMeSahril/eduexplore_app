import 'package:dio/dio.dart';

class PdfService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://195.88.211.177:5020/api/pdf',
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<bool> reportPdfRead(int userId, int kelasId) async {
    try {
      final response = await _dio.post(
        '/read',
        data: {'user_id': userId, 'kelas_id': kelasId},
      );
      return response.statusCode == 200;
    } catch (e) {
      print("❌ Dio error on reportPdfRead: $e");
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getPdfByKelas(int kelasId) async {
    try {
      final response = await _dio.get('/$kelasId');
      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List)
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
      return [];
    } catch (e) {
      print("❌ Dio error on getPdfByKelas: $e");
      return [];
    }
  }
}
