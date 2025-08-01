import 'package:eduexplore_app/services/trophy_service.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/trophy_model.dart';
import 'dart:convert';

class TrophyController extends GetxController {
  var isLoading = true.obs;
  var trophy = Rxn<TrophyModel>();
  int? userId;
  Future<void> loadTrophy() async {
    isLoading.value = true;

    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('trophy_cache');

    if (cached != null) {
      trophy.value = TrophyModel.fromJson(jsonDecode(cached));
      isLoading.value = false;
    }

    final result = await TrophyService.fetchTrophy(userId!);
    if (result != null) {
      trophy.value = result;
      prefs.setString('trophy_cache', jsonEncode(result.toJson()));
    }

    isLoading.value = false;
  }

  Future<void> loadUserIdAndTrophy() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getInt('user_id');
    if (userId != null) {
      await loadTrophy();
    } else {
      isLoading.value = false;
    }
  }

  List<String> trophySpesial = [
    "assets/img/1.png",
    "assets/img/2.png",
    "assets/img/3.png",
    "assets/img/4.png",
    "assets/img/5.png",
    "assets/img/6.png",
    "assets/img/7.png",
  ];
  @override
  void onInit() {
    super.onInit();
    loadUserIdAndTrophy();
  }
}
