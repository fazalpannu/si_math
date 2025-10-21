import 'package:flutter/material.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/Widget/ProfileTextField.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Personal Info",
          style: TextStyle(
            fontFamily: "Montserrat Alternates",
            fontWeight: FontWeight.w700, // Bold
            fontStyle: FontStyle.normal,
            fontSize: 25.49,
            height: 32.77 / 25.49, // line-height ÷ font-size ≈ 1.285
            letterSpacing: 0.09,
            color: Colors.black, // change if you have a specific color
          ),
          textAlign: TextAlign.center,
        ),
        // centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 20),
            InkWell(
                onTap: () {
                  // open image picker
                },
                child: Stack(
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey[300],
                        backgroundImage: const AssetImage("assets/img.png"),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: MediaQuery.of(context).size.width / 2 -
                          60, // aligns to avatar edge
                      child: Container(
                        width: 31.12,
                        height: 31.12,
                        decoration: BoxDecoration(
                          color: const Color(0xFFCF4233), // background
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0x26000000), // #00000026
                              offset: const Offset(0, 1.3),
                              blurRadius: 3.89,
                              spreadRadius: 1.3,
                            ),
                            BoxShadow(
                              color: const Color(0x4D000000), // #0000004D
                              offset: const Offset(0, 1.3),
                              blurRadius: 2.59,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(
                            "assets/pin.png", // your pin icon
                            width: 16,
                            height: 16,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
            SizedBox(height: 30),
            CustomTextField2(label: "Full Name", hint: "John Andrew"),
            CustomTextField2(label: "Email", hint: "john@email.com"),
            CustomTextField2(label: "Date of Birth", hint: "12/09/1995"),
            CustomTextField2(label: "Country", hint: "United States"),
            CustomTextField2(label: "Phone Number", hint: "+1 234 567 890"),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: PrimaryButton(text: "Save", onPressed: () {}),
            )
          ],
        ),
      ),
    );
  }
}
