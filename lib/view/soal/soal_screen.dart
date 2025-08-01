import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/soal_controller.dart';

class SoalScreen extends StatelessWidget {
  final int provinsiId;
  final int pulauId;
  final controller = Get.put(SoalController());

  SoalScreen({super.key, required this.provinsiId, required this.pulauId});

  @override
  Widget build(BuildContext context) {
    controller.loadSoal(provinsiId);

    return WillPopScope(
      onWillPop: () async {
        Get.delete<SoalController>(); // 🔥 Trigger onClose()
        return true;
      },
      child: Scaffold(
        body: Obx(() {
          if (controller.soalList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final soal = controller.soalList[controller.currentIndex.value];
          final selected = controller.jawabanDipilih.value;
          final isBenar = controller.isBenar.value;
          final isLoading = controller.isLoadingJawaban.value;
          final selectedHuruf =
              selected != null ? ['A', 'B', 'C', 'D'][selected] : null;

          return Stack(
            children: [
              Container(
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/img/bg.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const BackButton(),
                                Row(
                                  children: [
                                    Text(
                                      "${controller.lives.value}",
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Keterangan
                          if (soal["keterangan"] != null)
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                soal["keterangan"],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                          // Gambar soal
                          if (soal['gambar_soal'] != null)
                            Container(
                              height: 300,
                              margin: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Image.network(
                                  "http://195.88.211.177:5020/static/img/${soal['gambar_soal']}",
                                  fit: BoxFit.contain,
                                  errorBuilder:
                                      (ctx, err, _) =>
                                          const Text("Gagal memuat gambar"),
                                ),
                              ),
                            ),

                          // Pertanyaan
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              soal['pertanyaan'] ?? '',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          // Pilihan jawaban
                          ...['A', 'B', 'C', 'D'].asMap().entries.map((entry) {
                            final i = entry.key;
                            final huruf = entry.value;
                            final opsi = soal['pilihan'][huruf]?['teks'] ?? '-';

                            bool isCorrect =
                                !isLoading &&
                                selected != null &&
                                huruf == selectedHuruf &&
                                isBenar;
                            bool isWrong =
                                !isLoading &&
                                selected != null &&
                                huruf == selectedHuruf &&
                                !isBenar;

                            Color bg = Colors.white;
                            Color textColor = Colors.black;
                            IconData? icon;

                            if (isCorrect) {
                              bg = Colors.green.shade100;
                              textColor = Colors.green;
                              icon = Icons.check_circle;
                            } else if (isWrong) {
                              bg = Colors.red.shade100;
                              textColor = Colors.red;
                              icon = Icons.cancel;
                            }

                            return GestureDetector(
                              onTap: () {
                                final hurufPilihan = ['A', 'B', 'C', 'D'][i];
                                print("Klik pada pilihan $hurufPilihan");
                                print(
                                  "isLoading: ${controller.isLoadingJawaban.value}, sudahJawab: ${controller.jawabanDipilih.value}",
                                );

                                if (!controller.isLoadingJawaban.value &&
                                    controller.jawabanDipilih.value == null) {
                                  Get.defaultDialog(
                                    title: "Konfirmasi Jawaban",
                                    middleText:
                                        "Apakah Anda yakin memilih jawaban $hurufPilihan?",
                                    textConfirm: "Ya",
                                    textCancel: "Batal",
                                    confirmTextColor: Colors.white,
                                    onConfirm: () {
                                      Get.back();
                                      controller.jawab(i, pulauId);
                                      Get.delete<
                                        SoalController
                                      >(); // trigger onClose()
                                    },
                                  );
                                }
                              },

                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 6,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: bg,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        opsi,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: textColor,
                                        ),
                                      ),
                                    ),
                                    if (icon != null)
                                      Icon(icon, color: textColor),
                                  ],
                                ),
                              ),
                            );
                          }),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Overlay loading
              if (isLoading)
                Container(
                  color: Colors.black.withOpacity(0.4),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        }),
      ),
    );
  }
}
