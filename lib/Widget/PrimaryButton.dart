import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFCF4233),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFA63C30),
              offset: Offset(0, 4),
              blurRadius: 0,
              spreadRadius: 1,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: "Look Boys",
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: Colors.white,
            // shadows: [
            //   Shadow(
            //     offset: Offset(2, 2),
            //     blurRadius: 4,
            //     color: Colors.black54,
            //   ),
            // ],
          ),
        ),
      ),
    );
  }
}
