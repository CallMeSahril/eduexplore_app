import 'package:dio/dio.dart';

class KelasService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://195.88.211.177:5020/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // Ambil semua kelas
  Future<List<dynamic>> getAllKelas() async {
    try {
      final response = await _dio.get('/kelas');
      print(response);
      return response.data;
    } on DioException catch (e) {
      print(e.response?.data);
      throw Exception(
        e.response?.data['pesan'] ?? 'Gagal mengambil data kelas',
      );
    }
  }

  // Ambil kelas berdasarkan ID
  Future<Map<String, dynamic>> getKelasById(int id) async {
    try {
      final response = await _dio.get('/kelas/$id');
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Kelas tidak ditemukan');
    }
  }

  // Tambah kelas baru
  Future<void> createKelas(String namaKelas) async {
    try {
      await _dio.post('/kelas', data: {"nama_kelas": namaKelas});
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal menambah kelas');
    }
  }

  // Update kelas
  Future<void> updateKelas(int id, String namaKelas) async {
    try {
      await _dio.put('/kelas/$id', data: {"nama_kelas": namaKelas});
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal memperbarui kelas');
    }
  }

  // Hapus kelas
  Future<void> deleteKelas(int id) async {
    try {
      await _dio.delete('/kelas/$id');
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal menghapus kelas');
    }
  }
}
