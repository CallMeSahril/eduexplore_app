import 'package:eduexplore_app/controller/music_controller.dart';
import 'package:eduexplore_app/view/login/login_screen.dart';
import 'package:eduexplore_app/view/penganturan/feedback_form_screen.dart';
import 'package:eduexplore_app/view/penganturan/help_center_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PengaturanScreen extends StatefulWidget {
  const PengaturanScreen({super.key});

  @override
  State<PengaturanScreen> createState() => _PengaturanScreenState();
}

class _PengaturanScreenState extends State<PengaturanScreen> {
  bool efekSuara = true;
  bool notifikasi = false;
  String bahasa = 'ENG';

  final emailController = TextEditingController(text: 'example@gmail.com');
  final passwordController = TextEditingController(text: 'password123');

  final MusicController musicController = Get.find<MusicController>();

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _changePassword(
    String oldPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    if (userId == null) {
      Get.snackbar("Gagal", "User tidak ditemukan");
      return;
    }

    final url = Uri.parse(
      "http://195.88.211.177:5020/api/user/change-password/$userId",
    );

    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "old_password": oldPassword,
          "new_password": newPassword,
          "confirm_password": confirmPassword,
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        Get.snackbar(
          "Berhasil",
          responseData['message'] ?? "Password berhasil diganti",
        );
      } else {
        Get.snackbar(
          "Gagal",
          responseData['message'] ?? "Gagal mengganti password",
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan saat menghubungi server");
      print("Ganti password error: $e");
    }
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      efekSuara = prefs.getBool('music_on') ?? true;
      notifikasi = prefs.getBool('notifikasi_on') ?? false;

      final savedEmail = prefs.getString('email') ?? '';
      emailController.text = savedEmail;
    });
    musicController.toggleMusic(efekSuara);
  }

  Future<void> _saveEfekSuara(bool val) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('music_on', val);
    musicController.toggleMusic(val);
    setState(() => efekSuara = val);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAll(() => LoginScreen());
  }

  Future<void> deleteAccount() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    if (userId == null) {
      Get.snackbar("Gagal", "User tidak ditemukan");
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Hapus Akun"),
            content: const Text("Apakah kamu yakin ingin menghapus akun ini?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Batal"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  "Ya, Hapus",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );

    if (confirm != true) return;

    final url = Uri.parse(
      "http://195.88.211.177:5020/api/user/$userId",
    ); // ganti dengan endpoint backend kamu

    try {
      final response = await http.delete(url);

      if (response.statusCode == 200) {
        await prefs.clear();
        Get.offAll(() => const LoginScreen());
        Get.snackbar("Berhasil", "Akun berhasil dihapus");
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar("Gagal", error['message'] ?? "Gagal menghapus akun");
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan koneksi");
      print("Hapus akun error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 50),
        _buildPengaturanBox(),
        const SizedBox(height: 16),
        _buildAkunBox(),
        const SizedBox(height: 16),
        _buildMenuItem(title: "Pusat bantuan", titleTwo: "Masukan"),
      ],
    );
  }

  Widget _buildPengaturanBox() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSwitchTile("Efek suara", efekSuara, _saveEfekSuara),
          _buildSwitchTile("Notifikasi", notifikasi, (val) async {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool('notifikasi_on', val);
            setState(() => notifikasi = val);

            // ✅ Info tambahan untuk developer
            if (val) {
              print(
                "✅ Notifikasi waktu bermain diaktifkan. Timer 30 menit akan berjalan saat app dibuka kembali.",
              );
            } else {
              print(
                "🚫 Notifikasi waktu bermain dimatikan. Timer tidak akan dijalankan.",
              );
            }

            // Optional: jika ingin memicu langsung, panggil ke controller atau timer (dengan GetX/global handler)
          }),

          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     const Text(
          //       "Bahasa",
          //       style: TextStyle(
          //         fontSize: 16,
          //         fontWeight: FontWeight.w500,
          //         color: Color(0xff2E5687),
          //       ),
          //     ),
          //     Container(
          //       decoration: BoxDecoration(
          //         color: const Color(0xffD7EFFE),
          //         borderRadius: BorderRadius.circular(20),
          //       ),
          //       child: Row(
          //         children: [
          //           _buildLanguageOption("IND"),
          //           _buildLanguageOption("ENG"),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildAkunBox() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildEmailPasswordSection(),
          const SizedBox(height: 12),
          _buildLogoutDelete("Keluar dari akun", logout, Colors.red),
          _buildLogoutDelete(
            "Ganti password",
            () => _showChangePasswordDialog(),
            Colors.blue,
          ),

          _buildLogoutDelete("Hapus akun", deleteAccount, Colors.red),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String label, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xff2E5687),
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }

  Widget _buildLanguageOption(String label) {
    bool isSelected = bahasa == label;
    return GestureDetector(
      onTap: () => setState(() => bahasa = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.blue : Colors.black54,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({required String title, required String titleTwo}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff2E5687),
              ),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Get.to(() => const HelpCenterScreen());
            },
          ),
          ListTile(
            title: Text(
              titleTwo,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff2E5687),
              ),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.to(() => const FeedbackFormScreen()),
          ),
        ],
      ),
    );
  }

  Widget buildEmailPasswordSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          _buildInputRow("Email", emailController, hint: "example@gmail.com"),
          // const SizedBox(height: 12),
          // _buildInputRow("Ubah password", passwordController, isPassword: true),
        ],
      ),
    );
  }

  Widget _buildInputRow(
    String label,
    TextEditingController controller, {
    String hint = '',
    bool isPassword = false,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xff2E5687),
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    readOnly: true,
                    controller: controller,
                    obscureText: isPassword,
                    decoration: InputDecoration(
                      hintText: hint,
                      border: InputBorder.none,
                    ),
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                const Icon(Icons.edit, size: 18, color: Colors.grey),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLogoutDelete(String label, VoidCallback onTap, Color color) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ),
    );
  }

  void _showChangePasswordDialog() {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Ganti Password"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: oldPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Password Lama"),
                ),
                TextField(
                  controller: newPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Password Baru"),
                ),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Konfirmasi Password Baru",
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _changePassword(
                  oldPasswordController.text.trim(),
                  newPasswordController.text.trim(),
                  confirmPasswordController.text.trim(),
                );
              },
              child: const Text("Ganti"),
            ),
          ],
        );
      },
    );
  }
}
