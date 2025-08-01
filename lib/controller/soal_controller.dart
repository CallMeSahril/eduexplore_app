import 'dart:convert';

import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/services/unlock_service.dart';
import 'package:eduexplore_app/view/dashboard/dashboard_screen.dart';
import 'package:eduexplore_app/view/denah/peta_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/soal_service.dart';
import '../services/jawaban_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/soal_service.dart';
import '../services/jawaban_service.dart';
import '../services/unlock_service.dart';

class SoalController extends GetxController {
  final _soalService = SoalService();
  final _jawabanService = JawabanService();
  final _unlockService = UnlockService();
  final controller = Get.put(PetaController());
  var soalList = [].obs;
  var currentIndex = 0.obs;
  var jawabanDipilih = RxnInt();
  var isBenar = false.obs;
  var lives = 5.obs;
  var soalSelesai = false.obs;
  var isLoadingJawaban = false.obs;
  @override
  void onClose() {
    super.onClose();
    print('SoalController onClose() dipanggil');

    // Reset semua variabel ke nilai awal
    soalList.clear();
    currentIndex.value = 0;
    jawabanDipilih.value = null;
    isBenar.value = false;
    lives.value = 5;
    soalSelesai.value = false;
    isLoadingJawaban.value = false;

    // Jika menggunakan controller lain, bisa dihapus juga jika perlu
    // Get.delete<PetaController>();
  }

  VoidCallback? onAnswered;
  Future<void> loadSoal(int provinsiId) async {
    final prefs = await SharedPreferences.getInstance();
    final kelasId = prefs.getInt('kelas_id') ?? 0;
    final userId = prefs.getInt('user_id') ?? 0;
    final cacheKey = 'soal_cache_${userId}_$provinsiId';

    try {
      // ✅ Ambil dari cache dulu
      final cachedJson = prefs.getString(cacheKey);
      if (cachedJson != null) {
        final cachedData = jsonDecode(cachedJson) as Map<String, dynamic>;
        soalList.value = [cachedData];
        currentIndex.value = 0;
        jawabanDipilih.value = null;
        isBenar.value = false;
        lives.value = cachedData['lives'] ?? 5;
      }

      // ✅ Tetap ambil dari API (data fresh)
      final dataList = await _soalService.fetchSoalByProvinsi(
        provinsiId,
        kelasId,
        userId,
        1,
      );

      soalList.value = dataList;
      currentIndex.value = 0;
      jawabanDipilih.value = null;
      isBenar.value = false;
      lives.value = dataList[0]['lives'] ?? 5;

      // ✅ Simpan ke cache
      prefs.setString(cacheKey, jsonEncode(dataList[0]));
    } catch (e) {
      Get.defaultDialog(
        title: "❗ Tidak Bisa Memuat Soal",
        middleText: e.toString().replaceAll('Exception: ', ''),
        confirm: ElevatedButton(
          onPressed: () {
            Get.back();
            Get.back();
          },
          child: const Text("Baca Materi"),
        ),
      );
    }
  }

  Future<void> jawab(int index, int pulauId) async {
    if (soalSelesai.value || isLoadingJawaban.value) return;

    isLoadingJawaban.value = true;
    final soal = soalList[currentIndex.value];
    final pilihanUser = ['A', 'B', 'C', 'D'][index];

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id') ?? 0;

    try {
      final result = await _jawabanService.submitJawaban(
        soalId: soal['id'],
        jawaban: pilihanUser,
      );

      jawabanDipilih.value = index;

      // 💡 Amankan akses response
      final data = result['data'] ?? result;
      isBenar.value = data['benar'] ?? false;
      lives.value = data['lives'] ?? lives.value;
      soalSelesai.value = true;
      soalSelesai.value = true;

      showFeedbackDialog(benar: isBenar.value);
      print(
        "Jawaban: $pilihanUser, Benar: ${isBenar.value}, Lives: ${lives.value}",
      );
      onAnswered?.call();
    } catch (e) {
      Get.snackbar('Error', 'Gagal menjawab: $e');
      print("Error saat submit jawaban: $e");
    } finally {
      isLoadingJawaban.value = false;
    }
  }

  void showFeedbackDialog({required bool benar}) {
    Get.defaultDialog(
      title: benar ? "👍" : "👎",
      titleStyle: const TextStyle(fontSize: 40),
      middleText: benar ? "Hore jawabanmu benar!" : "Wah jawabanmu salah",
      middleTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: benar ? Colors.green : Colors.red,
      ),
      confirm: ElevatedButton(
        onPressed: () {
          // Get.offAll(BackgroundPage(child: DashboardScreen()));
          Get.back();
          Get.back();
          // controller.loadProgress();
        },
        child: const Text("Lanjut"),
      ),
      barrierDismissible: false,
    );
  }
}
