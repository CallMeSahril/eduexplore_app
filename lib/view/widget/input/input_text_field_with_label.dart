import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InputTextFieldWithLabel extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isPassword;
  final TextEditingController controller;

  const InputTextFieldWithLabel({
    Key? key,
    required this.icon,
    required this.label,
    required this.controller,
    this.isPassword = false,
  }) : super(key: key);

  @override
  State<InputTextFieldWithLabel> createState() =>
      _InputTextFieldWithLabelState();
}

class _InputTextFieldWithLabelState extends State<InputTextFieldWithLabel> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    final isPasswordField = widget.isPassword;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(widget.icon, size: 18, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              widget.label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          obscureText: isPasswordField ? _isObscure : false,
          decoration: InputDecoration(
            suffixIcon:
                isPasswordField
                    ? IconButton(
                      icon: Icon(
                        _isObscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                    )
                    : null,
            hintText: widget.label,
            hintStyle: GoogleFonts.poppins(color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
