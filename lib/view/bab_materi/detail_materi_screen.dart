import 'package:eduexplore_app/controller/pdf_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class DetailMateriScreen extends StatefulWidget {
  final String pdfFileName; // contoh: 'IPAS-BS-KLS-IV.pdf'

  const DetailMateriScreen({super.key, required this.pdfFileName});

  @override
  State<DetailMateriScreen> createState() => _DetailMateriScreenState();
}

class _DetailMateriScreenState extends State<DetailMateriScreen> {
  late PdfViewerController _pdfViewerController;
  final PdfController _controller = Get.find<PdfController>();
  int _currentPage = 1;
  int _totalPages = 1;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();

    // Delay agar dokumen terload dulu baru scroll
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final lastPage = _controller.lastPageMap[widget.pdfFileName] ?? 1;
      Future.delayed(const Duration(milliseconds: 500), () {
        _pdfViewerController.jumpToPage(lastPage);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final String assetPath = "assets/pdf/${widget.pdfFileName}";

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/img/bg.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.black87,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          'Judul Materi Pembelajaran',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

                // PDF Viewer
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Stack(
                      children: [
                        SfPdfViewer.asset(
                          assetPath,
                          controller: _pdfViewerController,
                          pageLayoutMode: PdfPageLayoutMode.single,
                          enableDoubleTapZooming: false,
                          onPageChanged: (details) async {
                            setState(() {
                              _currentPage = details.newPageNumber;
                            });

                            if (_totalPages > 0) {
                              _controller.updatePdfProgress(
                                widget.pdfFileName,
                                details.newPageNumber,
                                _totalPages,
                              );
                            }

                            final shouldReward = await _controller
                                .increaseNavigationCountAndCheckReward(
                                  widget.pdfFileName,
                                );

                            if (shouldReward) {
                              final success = await _controller.reportPdfRead();
                              if (success) {
                                if (!Get.isSnackbarOpen) {
                                  Get.snackbar(
                                    "🎉 Nyawa +1",
                                    "nyawa bertambah!",
                                  );
                                }
                              } else {
                                if (!Get.isSnackbarOpen) {
                                  Get.snackbar(
                                    "Gagal",
                                    "Gagal menambahkan nyawa.",
                                  );
                                }
                              }
                            } else {
                              // SnackBar aman, tidak tubrukan
                              // if (!Get.isSnackbarOpen) {
                              //   Get.snackbar(
                              //     "Info",
                              //     "Kamu berpindah halaman.",
                              //     snackPosition: SnackPosition.BOTTOM,
                              //     duration: const Duration(seconds: 1),
                              //   );
                              // }
                            }
                          },

                          onDocumentLoaded: (details) {
                            setState(() {
                              _totalPages = details.document.pages.count;
                            });

                            final lastPage =
                                _controller.lastPageMap[widget.pdfFileName] ??
                                1;
                            _controller.updatePdfProgress(
                              widget.pdfFileName,
                              lastPage,
                              _totalPages,
                            );
                          },
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Icon(
                            Icons.bookmark,
                            color: Colors.blue.shade300,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Navigasi + Tombol Selesai
                Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 20),
                  child: Column(
                    children: [
                      Text(
                        '$_currentPage / $_totalPages',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed:
                                _currentPage > 1
                                    ? () => _pdfViewerController.previousPage()
                                    : null,
                            icon: const Icon(Icons.arrow_back_ios),
                            color: const Color(0xff2E5687),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed:
                                _currentPage < _totalPages
                                    ? () => _pdfViewerController.nextPage()
                                    : null,
                            icon: const Icon(Icons.arrow_forward_ios),
                            color: const Color(0xff2E5687),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (_currentPage == _totalPages)
                        ElevatedButton(
                          onPressed: () async {
                            final success = await _controller.reportPdfRead();
                            if (success) {
                              Get.snackbar(
                                "Berhasil",
                                "Progress membaca dikirim.",
                              );
                            } else {
                              Get.snackbar(
                                "Gagal",
                                "Gagal melaporkan progress.",
                              );
                            }
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff2E5687),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Selesai",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
