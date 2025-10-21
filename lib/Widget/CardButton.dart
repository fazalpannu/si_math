import 'package:flutter/material.dart';
import 'package:si_math/Profile/RoleBase.dart';

class CustomCardButton extends StatelessWidget {
  final String img;
  final String text;
  final VoidCallback? onTap;

  const CustomCardButton({
    Key? key,
    required this.img,
    required this.text,
    this.onTap, // optional callback
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
          () {
            print("$text button tapped!");
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RoleBase()),
            );
          },
      child: Container(
        width: 210,
        height: 140,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFE5E5E5),
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFE5E5E5),
              offset: Offset(0, 2),
              blurRadius: 0,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(img),
              const SizedBox(height: 16),
              Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: "Look Boys",
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
                  height: 1.0,
                  letterSpacing: 1.2, // 6% of 20px
                  color: Color(0xFF18181B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
