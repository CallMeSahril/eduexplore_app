import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DropdownKelasWidget extends StatelessWidget {
  final String? selectedKelas;
  final Function(String?) onChanged;
  final List<String> daftarKelas;

  const DropdownKelasWidget({
    super.key,
    required this.selectedKelas,
    required this.onChanged,
    required this.daftarKelas,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label + Icon di atas dropdown
        Row(
          children: [
            const Icon(Icons.person_outline, color: Colors.white),
            const SizedBox(width: 6),
            Text(
              'Kelas',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Dropdown
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                offset: const Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedKelas,
              hint: Text(
                'Pilih Kelas',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.grey,
              ),
              isExpanded: true,
              items:
                  daftarKelas.map((kelas) {
                    return DropdownMenuItem<String>(
                      value: kelas,
                      child: Text(
                        kelas,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
