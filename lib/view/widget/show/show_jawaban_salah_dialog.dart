import 'package:flutter/material.dart';

class JawabanSalahDialog extends StatelessWidget {
  const JawabanSalahDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(24),
        width: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Gambar jempol & efek bintang
            Image.asset(
              'assets/img/thumbs_down.png', // Ganti dengan path gambar kamu
              height: 100,
            ),
            const SizedBox(height: 20),
            const Text(
              "Yah jawaban mu salah",
              style: TextStyle(
                fontSize: 18,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
                backgroundColor: Colors.white,
                side: const BorderSide(color: Colors.lightBlue),
                shadowColor: Colors.tealAccent,
              ),
              child: const Text(
                "Lanjut",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
