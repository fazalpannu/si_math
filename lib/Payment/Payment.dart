import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Widget/PrimaryButton.dart';

class PaymentMethodListScreen extends StatelessWidget {
  const PaymentMethodListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFF6F6F6),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 60),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF27272A),
                        size: 30,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                        child: Text(
                      'Select Method',
                      textAlign: TextAlign.start,
                      style: GoogleFonts.montserratAlternates(
                        fontWeight: FontWeight.w700, // Bold
                        fontSize: 25.49,
                        height: 32.77 / 25.49, // line-height: 32.77px
                        letterSpacing: 0.09,
                        color: const Color(0xFF27272A), // #27272A
                        shadows: const [
                          Shadow(
                            color: Colors.black,
                            offset: Offset(0, -0.91), // mimic inset shadow
                            blurRadius: 0,
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Tab Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _buildTab('E-Wallet', true),
                    const SizedBox(width: 8),
                    _buildTab('Bank Trasfer', false),
                    const SizedBox(width: 8),
                    _buildTab('QRIS', false),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Bank Detail Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Bank Detail',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildPaymentOption(
                      'Mandiri',
                      'assets/mandiri.png',
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BankDetailFormScreen(),
                        ),
                      ),
                    ),
                    _buildDivider(),
                    _buildPaymentOption(
                        'ShopeePay', 'assets/shopeepay.png', () {}),
                    _buildDivider(),
                    _buildPaymentOption('BNI', 'assets/bni.png', () {}),
                    _buildDivider(),
                    _buildPaymentOption('GoPay', 'assets/gopay.png', () {}),
                    _buildDivider(),
                    _buildPaymentOption('OVO', 'assets/ovo.png', () {}),
                    _buildDivider(),
                    _buildPaymentOption('QRIS', 'assets/qris.png', () {}),
                    _buildDivider(),
                    _buildPaymentOption('DANA', 'assets/dana.png', () {}),
                  ],
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildTab(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFFFDF4F3) : Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? const Color(0xFFD84339) : Colors.grey[300]!,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isSelected ? const Color(0xFFD84339) : Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String name, String iconPath, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  _getIcon(name),
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF18181B)),
          ],
        ),
      ),
    );
  }

  String _getIcon(String name) {
    final icons = {
      'Mandiri': '🏦',
      'ShopeePay': '🛒',
      'BNI': '🏦',
      'GoPay': '💳',
      'OVO': '💜',
      'QRIS': '📱',
      'DANA': '💵',
    };
    return icons[name] ?? '💳';
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.grey[200],
      height: 1,
    );
  }
}

// Screen 2: Bank Detail Form
class BankDetailFormScreen extends StatelessWidget {
  const BankDetailFormScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 65),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF27272A),
                            size: 30,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                            child: Text(
                          'Select Method',
                          textAlign: TextAlign.start,
                          style: GoogleFonts.montserratAlternates(
                            fontWeight: FontWeight.w700, // Bold
                            fontSize: 25.49,
                            height: 32.77 / 25.49, // line-height: 32.77px
                            letterSpacing: 0.09,
                            color: const Color(0xFF27272A), // #27272A
                            shadows: const [
                              Shadow(
                                color: Colors.black,
                                offset: Offset(0, -0.91), // mimic inset shadow
                                blurRadius: 0,
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Tab Buttons

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Text(
                            'Bank Detail',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Payment Method Selector
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey[300]!,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                'Payment Method',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '🏦 BNI',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Virtual Account Number',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey[300]!,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Meet Patel',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Payment Method',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey[300]!,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '\$564',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: Text(
                            'By placing this order, you agree to the\nTerms of Service & Privacy Policy.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Continue Button
          Padding(
              padding: const EdgeInsets.all(16),
              child: PrimaryButton(
                text: "Continue",
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PaymentSuccessScreen()),
                ),
              )),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

// Screen 3: Payment Success
class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center, // 50% 50%
            radius: 0.8, // controls gradient spread
            colors: [
              Color(0xFFCF4233), // inner color
              Color(0xFF902F24), // outer color
            ],
            stops: [0.7303, 1.0], // 73.03%, 100%
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset('assets/CloseIcon.png'),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset('assets/ShareIcon.png'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Success Card
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      // Success Icon
                      Container(child: Image.asset('assets/SuccessIcon.png')),
                      const SizedBox(height: 24),
                      Text(
                        'Payment Success!',
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w600, // SemiBold (600)
                          fontSize: 19.08,
                          height: 26.72 / 19.08, // line-height: 26.72px
                          letterSpacing: 0.0, // 0%
                          color: const Color(0xFF121212), // #121212
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Transaction Details
                      _buildDetailRow('References Number', '000085752257'),
                      // _buildDivider(),
                      _buildDetailRow('Date', 'Mar 22, 2023'),
                      // _buildDivider(),
                      _buildDetailRow('Time', '07:80 AM'),
                      // _buildDivider(),
                      _buildDetailRow('Payment Method', 'Credit Card'),
                      // _buildDivider(),
                      _buildDetailRow('Sender Name', 'Azna ijaz'),
                      _buildDivider(),
                      _buildDetailRow('Amount', 'IDR 1,000,000'),
                      _buildDivider(),
                      const Spacer(),
                      // Get PDF Receipt Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xFFFFCDD2),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            backgroundColor: const Color(0xFFFFF3F4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(
                                Icons.download,
                                color: Color(0xFFD84339),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Get PDF Receipt',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFD84339),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Back to Home Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD84339),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.grey[200],
      height: 1,
    );
  }
}
