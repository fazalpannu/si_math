import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Profile/SelectLevelPicker.dart';
import 'package:si_math/Widget/CardButton.dart';
import 'package:si_math/Widget/PrimaryButton.dart';

class Levelpicker extends StatelessWidget {
  const Levelpicker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 30),
                  Text(
                    "Select Level Picker",
                    style: TextStyle(
                      fontFamily: "Look Boys",
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFFE65C4F),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "You want to as:",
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
                  SizedBox(height: 120),
                  GestureDetector(
                    onTap: () {
                      print("Student button tapped!");
                      // Add navigation or action here
                    },
                    child: Container(
                      width: 311,
                      height: 88,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE36254),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFA94237),
                            offset: Offset(0, 4),
                            blurRadius: 0,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Grade (1-9)",
                        style: const TextStyle(
                          fontFamily: "Look Boys",
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              offset: Offset(2, 2),
                              blurRadius: 4,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      print(" button tapped!");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SelectLevelpicker()),
                      );
                    },
                    child: Container(
                      width: 311,
                      height: 88,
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
                            Text(
                              "Sub-Level",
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
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: PrimaryButton(text: "Continue", onPressed: () {}),
                  )
                ]),
          ),
        ));
  }
}
