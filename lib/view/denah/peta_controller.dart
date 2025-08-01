import 'package:eduexplore_app/services/user_progress_service.dart';
import 'package:eduexplore_app/view/denah/provinsi_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class PetaController extends GetxController {
  var isLoading = false.obs;
  var pulauList = <UserProgressModel>[].obs;

  final _service = UserProgressService();

  Future<void> loadProgress() async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt('user_id');
      if (userId == null) throw Exception("User belum login");

      // Coba ambil dari cache dulu
      final cached = prefs.getString('progress_cache_$userId');
      if (cached != null) {
        final cachedData = jsonDecode(cached) as List;
        pulauList.value =
            cachedData.map((item) => UserProgressModel.fromJson(item)).toList();
      }

      // Tetap fetch data baru
      final response = await _service.fetchUserProgressFull(userId);
      pulauList.value = response;

      // Simpan ke cache
      prefs.setString(
        'progress_cache_$userId',
        jsonEncode(response.map((e) => e.toJson()).toList()),
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
