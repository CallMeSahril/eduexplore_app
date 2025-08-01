import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/user_progress_service.dart';

class UserProgressController extends GetxController {
  final UserProgressService _service = UserProgressService();

  var isLoading = false.obs;
  var progressData = [].obs;

  Future<void> loadProgress() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt('user_id');
      if (userId == null) throw Exception("User ID tidak ditemukan.");

      final result = await _service.fetchUserProgressFull(userId);
      progressData.value = result;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
