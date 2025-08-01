import 'package:dio/dio.dart';

class SoalService {
  static const baseUrl =
      'http://195.88.211.177:5020'; // ganti sesuai kebutuhan

  final Dio _dio = Dio();

  Future<List<Map<String, dynamic>>> fetchSoalByProvinsi(
    int provinsiId,
    int kelasId,
    int userId,
    int page,
  ) async {
    try {
      final response = await _dio.get(
        '$baseUrl/api/soal/$provinsiId',
        queryParameters: {'kelas_id': kelasId, 'page': page, 'user_id': userId},
      );

      print("✅ Response soal: ${response.data}");

      // Bungkus ke list karena hanya 1 soal
      if (response.statusCode == 200 && response.data['id'] != null) {
        return [response.data];
      } else {
        throw Exception('Gagal mengambil data soal');
      }
    } on DioException catch (e) {
      // Tangani error dari server, termasuk 403
      print("✅ Response soal: ${e.response?.statusCode}");
      if (e.response?.statusCode == 403) {
        final message = e.response?.data['message'] ?? 'Nyawa tidak cukup';
        throw Exception(message);
      } else {
        throw Exception('Gagal mengambil soal (${e.response?.statusCode})');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
