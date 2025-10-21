import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField2 extends StatelessWidget {
  final String label;
  final String hint;

  const CustomTextField2({
    super.key,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label text
        Text(
          label,
          style: GoogleFonts.montserratAlternates(
            fontWeight: FontWeight.w400, // Regular
            fontSize: 16,
            height: 1.0, // line-height 100%
            letterSpacing: 0.09,
            color: const Color(0xFF3F3F46),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.montserratAlternates(
              fontWeight: FontWeight.w700, // Bold
              fontSize: 20,
              height: 1.27, // 25.49 / 20
              letterSpacing: 0.09,
              color: Colors.black,
            ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 4),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFCF4233), width: 1),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFCF4233), width: 1.2),
            ),
          ),
          style: GoogleFonts.montserratAlternates(
            fontWeight: FontWeight.w700, // Bold
            fontSize: 20,
            height: 1.27,
            letterSpacing: 0.09,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
