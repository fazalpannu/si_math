import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Profile/ProfileComplete.dart';
import 'package:si_math/Widget/CardButton.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class SelectLevelpicker extends StatelessWidget {
  const SelectLevelpicker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
        backgroundColor: isDark ? AppColors.darkScaffold : Colors.white,
        appBar: AppBar(
          backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back, 
              color: isDark ? AppColors.darkOnSurface : Colors.black,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  Text(
                    "Select you Level Picker",
                    style: TextStyle(
                      fontFamily: "Look Boys",
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      color: isDark ? AppColors.darkPrimary : const Color(0xFFE65C4F),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "You want to as:",
                    textAlign: TextAlign.center,
                    softWrap: true,
                    style: GoogleFonts.montserratAlternates(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.0,
                      letterSpacing: 0.0,
                      color: isDark ? AppColors.darkOnSurfaceVariant : const Color(0xFF686868),
                    ),
                  ),
                  SizedBox(height: 80),
                  GestureDetector(
                    onTap: () {
                      print("Student button tapped!");
                      // Add navigation or action here
                    },
                    child: Container(
                        width: 311,
                        height: 148,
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
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "SingaMath",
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
                                SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  "Singapore Math is a teaching approach, originally developed in Singapore, that emphasizes a deep understanding of mathematical concepts through a three-step process: concrete, pictorial, and abstract (CPA)",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.montserratAlternates(
                                    fontWeight: FontWeight.w400, // Regular
                                    fontSize: 12,
                                    height: 1.0, // line-height: 100%
                                    letterSpacing: 0.72, // 6% of 12px
                                    color: Colors.white, // text color
                                  ),
                                )
                              ]),
                        )),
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
                            builder: (context) => ProfileComplete()),
                      );
                    },
                    child: Container(
                      width: 311,
                      height: 128,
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
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Kumon method",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: "Look Boys",
                                  fontWeight: FontWeight.w400,
                                  fontSize: 20,
                                  height: 1.0,
                                  letterSpacing: 1.2,
                                  color: isDark ? AppColors.darkOnSurface : const Color(0xFF18181B),
                                ),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Text(
                                "The Kumon Method is a self-learning educational program that focuses on developing students' ability to learn independently through individualized, daily practic",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.montserratAlternates(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  height: 1.0,
                                  letterSpacing: 0.72,
                                  color: isDark ? AppColors.darkOnSurfaceVariant : const Color(0xFF3F3F46),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: PrimaryButton(
                        text: "Tap to start lessons", onPressed: () {}),
                  )
                ]),
          ),
        ));
  }
}
