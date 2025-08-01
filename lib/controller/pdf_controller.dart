import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/pdf_service.dart';

class PdfController extends GetxController {
  final PdfService _pdfService = PdfService();

  var pdfList = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var isReporting = false.obs;
  var readCounterMap = <String, int>{}.obs;
  int? userId;
  int? kelasId;
  var progressMap = <String, double>{}.obs; // key: pdfFileName, value: 0.0–1.0
  var lastPageMap =
      <String, int>{}.obs; // key: pdfFileName, value: lastPageRead

  void updatePdfProgress(String fileName, int currentPage, int totalPages) {
    final progress = currentPage / totalPages;
    progressMap[fileName] = progress;
    lastPageMap[fileName] = currentPage;
    saveProgressToPrefs(); // simpan setiap kali berubah
  }

  /// Ambil user_id dan kelas_id dari SharedPreferences
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getInt('user_id');
    kelasId = prefs.getInt('kelas_id');
    if (userId == null || kelasId == null) {
      Get.snackbar("Gagal", "User/Kelas belum login.");
    }
  }

  /// Ambil daftar PDF dari cache atau backend
  Future<void> fetchPdfByKelas() async {
    await loadUserData();

    if (kelasId == null) {
      Get.snackbar("Gagal", "kelas_id tidak ditemukan.");
      return;
    }

    isLoading(true);
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('pdf_cache_kelas_${kelasId!}');

    // Coba ambil dari cache dulu
    if (cached != null) {
      try {
        final decoded = jsonDecode(cached) as List;
        pdfList.assignAll(decoded.cast<Map<String, dynamic>>());
        print("✅ Data PDF diambil dari cache.");
      } catch (e) {
        print("⚠️ Gagal decode cache: $e");
      }
    }

    // Tetap ambil data terbaru dari backend (background refresh)
    try {
      final result = await _pdfService.getPdfByKelas(kelasId!);
      if (result.isNotEmpty) {
        pdfList.assignAll(result);
        prefs.setString('pdf_cache_kelas_${kelasId!}', jsonEncode(result));
        print("✅ PDF terbaru disimpan ke cache.");
      } else {
        Get.snackbar("Kosong", "Belum ada materi untuk kelas ini.");
      }
    } catch (e) {
      print("❌ Error fetchPdfByKelas: $e");
      if (pdfList.isEmpty) {
        Get.snackbar("Error", "Gagal mengambil data PDF.");
      }
    } finally {
      isLoading(false);
    }
  }

  var navigationCounterMap = <String, int>{}.obs;

  Future<bool> increaseNavigationCountAndCheckReward(String fileName) async {
    final prefs = await SharedPreferences.getInstance();
    final current = navigationCounterMap[fileName] ?? 0;
    final newCount = current + 1;
    navigationCounterMap[fileName] = newCount;
    await prefs.setString(
      'navigation_counter_map',
      jsonEncode(navigationCounterMap),
    );

    return newCount % 3 == 0; // reward tiap 3x pindah halaman
  }

  Future<void> loadNavigationCounter() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('navigation_counter_map');
    if (raw != null) {
      final decoded = Map<String, dynamic>.from(jsonDecode(raw));
      navigationCounterMap.assignAll(
        decoded.map((k, v) => MapEntry(k, v.toInt())),
      );
    }
  }

  /// Lapor ke backend bahwa user telah membaca PDF
  Future<bool> reportPdfRead() async {
    if (userId == null || kelasId == null) {
      await loadUserData();
    }

    if (userId == null || kelasId == null) {
      Get.snackbar("Gagal", "User atau kelas ID tidak tersedia.");
      return false;
    }

    isReporting(true);
    try {
      final success = await _pdfService.reportPdfRead(userId!, kelasId!);
      if (success) {
        // Get.snackbar("Berhasil", "Progress membaca dikirim.");
      } else {
        // Get.snackbar("Gagal", "Gagal melaporkan progress.");
      }
      return success;
    } catch (e) {
      print("❌ Error reportPdfRead: $e");
      Get.snackbar("Error", "Terjadi kesalahan saat melaporkan progress.");
      return false;
    } finally {
      isReporting(false);
    }
  }

  Future<bool> increaseReadCounterAndCheckReward(String fileName) async {
    final prefs = await SharedPreferences.getInstance();
    final current = readCounterMap[fileName] ?? 0;
    final newCount = current + 1;

    readCounterMap[fileName] = newCount;
    await prefs.setString('read_counter_map', jsonEncode(readCounterMap));

    // Hanya TRUE jika kelipatan 3
    return newCount % 3 == 0;
  }

  Future<void> loadReadCounterFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('read_counter_map');
    if (raw != null) {
      final decoded = Map<String, dynamic>.from(jsonDecode(raw));
      readCounterMap.assignAll(decoded.map((k, v) => MapEntry(k, v.toInt())));
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadProgressFromPrefs();
    loadReadCounterFromPrefs();
    loadNavigationCounter();
    fetchPdfByKelas();
  }

  // Simpan progress ke SharedPreferences
  Future<void> saveProgressToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('progress_map', jsonEncode(progressMap));
    prefs.setString('last_page_map', jsonEncode(lastPageMap));
  }

  // Muat progress dari SharedPreferences
  Future<void> loadProgressFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final progressRaw = prefs.getString('progress_map');
    final pageRaw = prefs.getString('last_page_map');

    if (progressRaw != null) {
      final decoded = Map<String, dynamic>.from(jsonDecode(progressRaw));
      progressMap.assignAll(decoded.map((k, v) => MapEntry(k, v.toDouble())));
    }

    if (pageRaw != null) {
      final decoded = Map<String, dynamic>.from(jsonDecode(pageRaw));
      lastPageMap.assignAll(decoded.map((k, v) => MapEntry(k, v.toInt())));
    }
  }
}
