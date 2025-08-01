import 'package:dio/dio.dart';
import 'package:eduexplore_app/view/denah/provinsi_model.dart';

class UserProgressService {
  static const String baseUrl = 'http://195.88.211.177:5020/api';

  final Dio _dio = Dio();

  // Fetch the full user progress
  Future<List<UserProgressModel>> fetchUserProgressFull(int userId) async {
    try {
      final response = await _dio.get('$baseUrl/pulau/map/$userId');
      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List)
            .map((item) => UserProgressModel.fromJson(item))
            .toList();
      } else {
        throw Exception('Data yang diterima tidak sesuai format.');
      }
    } on DioException catch (e) {
      throw Exception('Gagal mengambil progress pengguna: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
