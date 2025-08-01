import 'package:get/get.dart';
import '../services/bab_materi_service.dart';

class BabMateriController extends GetxController {
  final BabMateriService _service = BabMateriService();

  var listBab = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var selectedBab = Rxn<Map<String, dynamic>>();

  // Ambil semua Bab Materi
  Future<void> loadBabMateri() async {
    isLoading.value = true;
    try {
      final data = await _service.getAllBabMateri();
      listBab.assignAll(List<Map<String, dynamic>>.from(data));
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Ambil detail Bab Materi berdasarkan ID
  Future<void> getBabMateriById(int id) async {
    isLoading.value = true;
    try {
      final data = await _service.getBabMateriById(id);
      selectedBab.value = data;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Tambah Bab Materi
  Future<void> createBabMateri({
    required int materiId,
    required String judulBab,
    required int urutan,
    required String pdfPath,
  }) async {
    try {
      await _service.createBabMateri(
        materiId: materiId,
        judulBab: judulBab,
        urutan: urutan,
        pdfPath: pdfPath,
      );
      await loadBabMateri(); // Refresh
      Get.snackbar('Sukses', 'Bab materi berhasil ditambahkan');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // Update Bab Materi
  Future<void> updateBabMateri({
    required int id,
    required int materiId,
    required String judulBab,
    required int urutan,
    required String pdfPath,
  }) async {
    try {
      await _service.updateBabMateri(
        id: id,
        materiId: materiId,
        judulBab: judulBab,
        urutan: urutan,
        pdfPath: pdfPath,
      );
      await loadBabMateri(); // Refresh
      Get.snackbar('Sukses', 'Bab materi berhasil diperbarui');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  // Hapus Bab Materi
  Future<void> deleteBabMateri(int id) async {
    try {
      await _service.deleteBabMateri(id);
      await loadBabMateri(); // Refresh
      Get.snackbar('Sukses', 'Bab materi berhasil dihapus');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
