import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final String? svgIconPath;
  final VoidCallback onPressed;

  const CustomButton({
    Key? key,
    required this.text,
    this.svgIconPath,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 313,
        height: 60,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFFFDFDB),
              offset: Offset(0, 4),
              blurRadius: 1,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
            if (svgIconPath != null) ...[
              SvgPicture.asset(
              svgIconPath!,
              width: 22,
              height: 22,
              ),
              const SizedBox(width: 10),
            ],
            Text(
              text,
              style: const TextStyle(
              fontFamily: "Look Boys",
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xFF333333),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
