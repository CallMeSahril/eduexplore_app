import 'package:eduexplore_app/controller/pdf_controller.dart';
import 'package:eduexplore_app/view/bab_materi/detail_materi_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BabMateriScreen extends StatefulWidget {
  const BabMateriScreen({super.key});

  @override
  State<BabMateriScreen> createState() => _BabMateriScreenState();
}

class _BabMateriScreenState extends State<BabMateriScreen> {
  final PdfController controller = Get.put(PdfController());

  @override
  void initState() {
    super.initState();
    controller.fetchPdfByKelas();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.pdfList.isEmpty) {
        return const Center(child: Text("Tidak ada materi ditemukan."));
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.pdfList.length,
        itemBuilder: (context, index) {
          final bab = controller.pdfList[index];
          final pdfFileName = bab['url_pdf']; // nama file PDF
          final progress = controller.progressMap[pdfFileName] ?? 0.0;

          return _buildBabCard(
            judul: bab['judul'] ?? 'Judul tidak ada',
            subjudul: 'Subjudul Materi',
            label: 'BAB ${index + 1}',
            progress: progress,
            pdfUrl: pdfFileName,
          );
        },
      );
    });
  }

  Widget _buildBabCard({
    required String judul,
    required String subjudul,
    required String label,
    required double progress,
    required String pdfUrl,
  }) {
    return GestureDetector(
      onTap: () async {
        await Get.to(() => DetailMateriScreen(pdfFileName: pdfUrl));
        controller.fetchPdfByKelas();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian Atas
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xffD9D9D9),
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    judul,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xff2E5687),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subjudul,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xff2E5687),
                    ),
                  ),
                ],
              ),
            ),

            // Bagian Bawah
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2E5687),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      minHeight: 14,
                      value: progress,
                      backgroundColor: Colors.blue.shade100,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xff93E5CF),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "${(progress * 100).toStringAsFixed(0)}% dibaca",
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
