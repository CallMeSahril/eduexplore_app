import 'package:cached_network_image/cached_network_image.dart';
import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/denah/peta_controller.dart';
import 'package:eduexplore_app/view/denah/provinsi_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../soal/soal_screen.dart';
import 'data_pulau.dart';

import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/denah/peta_controller.dart';
import 'package:eduexplore_app/view/denah/provinsi_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../soal/soal_screen.dart';

class PetaIndonesiaScreen extends StatefulWidget {
  const PetaIndonesiaScreen({super.key});

  @override
  State<PetaIndonesiaScreen> createState() => _PetaIndonesiaScreenState();
}

class _PetaIndonesiaScreenState extends State<PetaIndonesiaScreen> {
  final controller = Get.put(PetaController());
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.loadProgress().then((_) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => scrollToFirstOpenedIsland(),
      );
    });
  }

  void scrollToFirstOpenedIsland() {
    final index = controller.pulauList.indexWhere(
      (pulau) => pulau.provinsi.any((prov) => prov.status == 'terbuka'),
    );

    if (index != -1 && scrollController.hasClients) {
      final estimatedHeightPerItem =
          MediaQuery.of(context).size.height * 0.6; // dinamis
      scrollController.animateTo(
        index * estimatedHeightPerItem,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.symmetric(vertical: 20),
          itemCount: controller.pulauList.length,
          itemBuilder: (context, index) {
            return DenahPulauWidget(
              model: controller.pulauList[index],
              onBack: scrollToFirstOpenedIsland,
            );
          },
        );
      }),
    );
  }
}

class DenahPulauWidget extends StatefulWidget {
  final UserProgressModel model;
  final VoidCallback? onBack;

  const DenahPulauWidget({super.key, required this.model, this.onBack});

  @override
  State<DenahPulauWidget> createState() => _DenahPulauWidgetState();
}

class _DenahPulauWidgetState extends State<DenahPulauWidget> {
  late Map<int, Offset> posisiProvinsi;
  final controller = Get.find<PetaController>(); // Hindari Get.put ganda

  @override
  void initState() {
    super.initState();
    posisiProvinsi = {
      for (var p in widget.model.provinsi)
        p.provinsiId: Offset(p.offsetX, p.offsetY),
    };
  }

  @override
  Widget build(BuildContext context) {
    final width = 400.0;
    final height = width * 1.5;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          clipBehavior: Clip.none, // penting agar tidak memotong widget

          children: [
            Image.asset(
              "assets/img/${widget.model.assetPulau}",
              fit: BoxFit.contain,
            ),

            ...widget.model.provinsi.map((p) {
              final posisi = posisiProvinsi[p.provinsiId]!;
              return Positioned(
                left: posisi.dx,
                top: posisi.dy,
                child: Column(
                  children: [
                    AnimatedScale(
                      scale: 1.2,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () {
                            print(
                              "Provinsi ${p.namaProvinsi} status: ${p.status}",
                            );
                            print("Provinsi isUnlocked: ${p.isUnlocked}");
                            if (p.isUnlocked) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => BackgroundPage(
                                        child: SoalScreen(
                                          provinsiId: p.provinsiId,
                                          pulauId: widget.model.pulauId,
                                        ),
                                      ),
                                ),
                              ).then((_) {
                                controller.loadProgress().then((_) {
                                  if (widget.onBack != null) {
                                    WidgetsBinding.instance
                                        .addPostFrameCallback((_) {
                                          widget.onBack!();
                                        });
                                  }
                                });
                              });
                            }
                          },
                          child: Container(
                            width: 64,
                            height: 64,
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Image.asset(
                                  'assets/img/bendera.png',
                                  width: 40,
                                ),
                                Image.asset(
                                  'assets/img/bendera.png',
                                  width: 40,
                                  color:
                                      p.status == 'selesai'
                                          ? Colors.white10
                                          : p.status == 'terbuka'
                                          ? Colors.blue
                                          : Colors.white,
                                ),
                                //                                 CachedNetworkImage(
                                //   imageUrl: "https://.../${p.assetProvinsi}",
                                //   width: 10,
                                //   placeholder: (context, url) => const SizedBox(width: 10, height: 10, child: CircularProgressIndicator(strokeWidth: 1)),
                                //   errorWidget: (context, url, error) => const Icon(Icons.error, size: 10),
                                // )
                                // Image.network(
                                //   "http://195.88.211.177:5020/static/provinsi/${p.assetProvinsi}",
                                //   width: 10,
                                //   errorBuilder:
                                //       (context, error, stackTrace) =>
                                //           const Icon(
                                //             Icons.error,
                                //             size: 10,
                                //             color: Colors.red,
                                //           ),
                                // ),
                                CachedNetworkImage(
                                  imageUrl:
                                      "http://195.88.211.177:5020/static/provinsi/${p.assetProvinsi}",
                                  width: 10,
                                  placeholder:
                                      (context, url) => const SizedBox(
                                        width: 10,
                                        height: 10,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 1,
                                        ),
                                      ),
                                  errorWidget:
                                      (context, url, error) => const Icon(
                                        Icons.error,
                                        size: 10,
                                        color: Colors.red,
                                      ),
                                ),
                                if (p.status == 'terkunci')
                                  const Icon(
                                    Icons.lock,
                                    size: 15,
                                    color: Colors.black54,
                                  ),
                                if (p.status == 'selesai')
                                  Icon(
                                    Icons.check_circle,
                                    size: 15,
                                    color: Colors.green[100],
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
