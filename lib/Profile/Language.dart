import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Profile/RoleBase.dart';
import 'package:si_math/Widget/CardButton.dart';
import 'package:si_math/Widget/PrimaryButton.dart';

class Language extends StatelessWidget {
  const Language({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  Text(
                    "Choose Language",
                    style: TextStyle(
                      fontFamily: "Look Boys",
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFFE65C4F),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "You want to learn, and ",
                    textAlign: TextAlign.center,
                    softWrap: true, // allow multiline
                    style: GoogleFonts.montserratAlternates(
                      fontSize: 16, // font-size: 16px
                      fontWeight: FontWeight.w500, // font-weight: 500 (Medium)
                      height: 1.0, // line-height: 100%
                      letterSpacing: 0.0, // letter-spacing: 0%
                      color: Color(0xFF686868), // text color (contrast with bg)
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "master it",
                    textAlign: TextAlign.center,
                    softWrap: true, // allow multiline
                    style: GoogleFonts.montserratAlternates(
                      fontSize: 16, // font-size: 16px
                      fontWeight: FontWeight.w500, // font-weight: 500 (Medium)
                      height: 1.0, // line-height: 100%
                      letterSpacing: 0.0, // letter-spacing: 0%
                      color: Color(0xFF686868), // text color (contrast with bg)
                    ),
                  ),
                  SizedBox(height: 30),
                  CustomCardButton(
                    img: 'assets/ind.png',
                    text: "Indonesian",
                    onTap: () {
                      // Navigation or custom action
                    },
                  ),
                  SizedBox(height: 30),
                  CustomCardButton(
                    img: 'assets/eng.png',
                    text: "English",
                    onTap: () {
                      // Navigation or custom action
                    },
                  ),
                  SizedBox(height: 30),
                  CustomCardButton(
                    img: 'assets/arb.png',
                    text: "Arabic",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RoleBase()),
                      );
                      // Navigation or custom action
                    },
                  ),
                  // SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: PrimaryButton(text: "Continue", onPressed: () {}),
                  )
                ]),
          ),
        ));
  }
}
