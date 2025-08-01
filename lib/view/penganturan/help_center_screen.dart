import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pusat Bantuan'),
        backgroundColor: const Color(0xff2E5687),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Pertanyaan Umum",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff2E5687),
            ),
          ),
          const SizedBox(height: 12),
          _buildFaqItem(
            question: "Bagaimana cara mengganti kata sandi?",
            answer:
                "Pergi ke menu Pengaturan > Ubah Password lalu simpan perubahan.",
          ),
          _buildFaqItem(
            question: "Kenapa tidak bisa mengakses materi?",
            answer: "Pastikan koneksi internet stabil dan akun Anda aktif.",
          ),
          _buildFaqItem(
            question: "Bagaimana cara mendapatkan nyawa?",
            answer:
                "Nyawa akan diberikan otomatis saat kamu menyelesaikan bacaan atau menjawab soal dengan benar.",
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          const Text(
            "Kontak Bantuan",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xff2E5687),
            ),
          ),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.email, color: Color(0xff2E5687)),
            title: Text("bearadventure15@gmail.com"),
            subtitle: Text("Email dukungan resmi"),
          ),
          const ListTile(
            leading: Icon(Icons.phone, color: Color(0xff2E5687)),
            title: Text("+62 851 2975 0344"),
            subtitle: Text("Kontak WhatsApp bantuan"),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem({required String question, required String answer}) {
    return ExpansionTile(
      title: Text(
        question,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Text(answer),
        ),
      ],
    );
  }
}
