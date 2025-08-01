import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../controller/trophy_controller.dart';
import '../widget/show/show_jawaban_salah_dialog.dart';

class PencapainScreen extends StatefulWidget {
  const PencapainScreen({super.key});

  @override
  State<PencapainScreen> createState() => _PencapainScreenState();
}

class _PencapainScreenState extends State<PencapainScreen> {
  final TrophyController controller = Get.put(TrophyController());
  String namaPengguna = '';

  @override
  void initState() {
    super.initState();
    controller.loadTrophy();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      namaPengguna = prefs.getString('nama') ?? 'Nama Pengguna';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final trophy = controller.trophy.value;

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// AVATAR & NAMA
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const JawabanSalahDialog(),
              );
            },
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/images/avatar.png'),
                ),
                const SizedBox(height: 8),
                Text(
                  namaPengguna,
                  style: const TextStyle(
                    color: Color(0xff2E5687),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Penghargaan Spesial",
                  style: TextStyle(
                    color: Color(0xff2E5687),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:
                      trophy?.pulau.isNotEmpty == true
                          ? GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: trophy!.pulau.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 1.8,
                                ),
                            itemBuilder: (context, index) {
                              final item = trophy!.pulau[index];
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    controller.trophySpesial[index],
                                    width: 50,
                                  ),
                                  // const Icon(
                                  //   Icons.emoji_events_rounded,
                                  //   size: 50,
                                  //   color: Colors.amber,
                                  // ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item.nama,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xff2E5687),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              );
                            },
                          )
                          : const Center(
                            child: Text(
                              "Belum ada penghargaan pulau",
                              style: TextStyle(
                                color: Color(0xff2E5687),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// ====== SECTION TROPHY PROVINSI ======
          Container(
            decoration: const BoxDecoration(color: Colors.white),
            child: GridView.builder(
              shrinkWrap: true, // ⬅️ Penting agar tinggi menyesuaikan isi
              physics:
                  const NeverScrollableScrollPhysics(), // ⬅️ Hindari konflik scroll dengan ListView
              itemCount: trophy?.provinsi.length ?? 0,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // jumlah kolom tetap
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio:
                    1, 
              ),
              itemBuilder: (context, index) {
                final item = trophy!.provinsi[index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        'http://195.88.211.177:5020/static/provinsi/${item.ikonUrl}',
                      ),
                      backgroundColor: Colors.grey[200],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.nama,
                      style: const TextStyle(fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
