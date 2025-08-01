import 'package:get/get.dart';
import '../services/kelas_service.dart';

class KelasController extends GetxController {
  final KelasService _kelasService = KelasService();

  var listKelas = [].obs;
  var isLoading = false.obs;

  Future<void> loadKelas() async {
    isLoading.value = true;
    try {
      listKelas.value = await _kelasService.getAllKelas();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
