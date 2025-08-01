import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class MusicController extends GetxController {
  final AudioPlayer _player = AudioPlayer();
  var isPlaying = false.obs;

  Future<void> initMusic() async {
    try {
      await _player.setAsset('assets/audio/bgm.mp3');
      await _player.setLoopMode(LoopMode.one);
      await _player.play();
      isPlaying.value = true;
    } catch (e) {
      print("❌ Gagal memutar musik: $e");
    }
  }

  void toggleMusic(bool status) {
    if (status) {
      _player.play();
      isPlaying.value = true;
    } else {
      _player.pause();
      isPlaying.value = false;
    }
  }

  Future<void> stopMusic() async {
    try {
      await _player.stop();
      isPlaying.value = false;
    } catch (e) {
      print("❌ Gagal stop musik: $e");
    }
  }

  Future<void> pauseMusic() async {
    try {
      await _player.pause();
      isPlaying.value = false;
    } catch (e) {
      print("❌ Gagal pause musik: $e");
    }
  }

  @override
  void onClose() {
    _player.dispose();
    super.onClose();
  }
}
