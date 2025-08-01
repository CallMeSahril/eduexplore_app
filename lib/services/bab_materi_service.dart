import 'package:dio/dio.dart';

class BabMateriService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://127.0.0.1:5000/bab_materi',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
  ));

  // Ambil semua bab materi
  Future<List<dynamic>> getAllBabMateri() async {
    try {
      final response = await _dio.get('');
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal mengambil data bab materi');
    }
  }

  // Ambil satu bab materi by ID
  Future<Map<String, dynamic>> getBabMateriById(int id) async {
    try {
      final response = await _dio.get('/$id');
      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Bab materi tidak ditemukan');
    }
  }

  // Tambah bab materi
  Future<void> createBabMateri({
    required int materiId,
    required String judulBab,
    required int urutan,
    required String pdfPath,
  }) async {
    try {
      await _dio.post('', data: {
        "materi_id": materiId,
        "judul_bab": judulBab,
        "urutan": urutan,
        "pdf_path": pdfPath,
      });
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal menambahkan bab materi');
    }
  }

  // Update bab materi
  Future<void> updateBabMateri({
    required int id,
    required int materiId,
    required String judulBab,
    required int urutan,
    required String pdfPath,
  }) async {
    try {
      await _dio.put('/$id', data: {
        "materi_id": materiId,
        "judul_bab": judulBab,
        "urutan": urutan,
        "pdf_path": pdfPath,
      });
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal memperbarui bab materi');
    }
  }

  // Hapus bab materi
  Future<void> deleteBabMateri(int id) async {
    try {
      await _dio.delete('/$id');
    } on DioException catch (e) {
      throw Exception(e.response?.data['pesan'] ?? 'Gagal menghapus bab materi');
    }
  }
}
