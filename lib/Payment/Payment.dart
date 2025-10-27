import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class PaymentMethodListScreen extends StatelessWidget {
  const PaymentMethodListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
        backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFF6F6F6),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 60),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back,
                        color: isDark ? AppColors.darkOnSurface : const Color(0xFF27272A),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                        child: Text(
                      'Select Method',
                      textAlign: TextAlign.start,
                      style: GoogleFonts.montserratAlternates(
                        fontWeight: FontWeight.w700,
                        fontSize: 25.49,
                        height: 32.77 / 25.49,
                        letterSpacing: 0.09,
                        color: isDark ? AppColors.darkOnSurface : const Color(0xFF27272A),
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
                    _buildTab('E-Wallet', true, isDark),
                    const SizedBox(width: 8),
                    _buildTab('Bank Trasfer', false, isDark),
                    const SizedBox(width: 8),
                    _buildTab('QRIS', false, isDark),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Bank Detail Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : Colors.white,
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
                    Text(
                      'Bank Detail',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkOnSurface : Colors.black,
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
                      isDark,
                    ),
                    _buildDivider(isDark),
                    _buildPaymentOption('ShopeePay', 'assets/shopeepay.png', () {}, isDark),
                    _buildDivider(isDark),
                    _buildPaymentOption('BNI', 'assets/bni.png', () {}, isDark),
                    _buildDivider(isDark),
                    _buildPaymentOption('GoPay', 'assets/gopay.png', () {}, isDark),
                    _buildDivider(isDark),
                    _buildPaymentOption('OVO', 'assets/ovo.png', () {}, isDark),
                    _buildDivider(isDark),
                    _buildPaymentOption('QRIS', 'assets/qris.png', () {}, isDark),
                    _buildDivider(isDark),
                    _buildPaymentOption('DANA', 'assets/dana.png', () {}, isDark),
                  ],
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildTab(String text, bool isSelected, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected 
          ? (isDark ? AppColors.darkSurface : const Color(0xFFFDF4F3))
          : (isDark ? AppColors.darkSurfaceVariant : const Color(0xFFFFFFFF)),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected 
            ? (isDark ? AppColors.darkPrimary : const Color(0xFFD84339))
            : (isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isSelected 
            ? (isDark ? AppColors.darkPrimary : const Color(0xFFD84339))
            : (isDark ? AppColors.darkOnSurfaceVariant : Colors.grey[600]),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String name, String iconPath, VoidCallback onTap, bool isDark) {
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
                color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[100],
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
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right, 
              color: isDark ? AppColors.darkOnSurface : const Color(0xFF18181B),
            ),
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

  Widget _buildDivider(bool isDark) {
    return Divider(
      color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[200],
      height: 1,
    );
  }
}

// Screen 2: Bank Detail Form
class BankDetailFormScreen extends StatelessWidget {
  const BankDetailFormScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFF5F5F5),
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
                          child: Icon(
                            Icons.arrow_back,
                            color: isDark ? AppColors.darkOnSurface : const Color(0xFF27272A),
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(
                          'Select Method',
                          textAlign: TextAlign.start,
                          style: GoogleFonts.montserratAlternates(
                            fontWeight: FontWeight.w700,
                            fontSize: 25.49,
                            height: 32.77 / 25.49,
                            letterSpacing: 0.09,
                            color: isDark ? AppColors.darkOnSurface : const Color(0xFF27272A),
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
                      color: isDark ? AppColors.darkSurface : Colors.white,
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
                        Center(
                          child: Text(
                            'Bank Detail',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.darkOnSurface : Colors.black,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Payment Method Selector
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Payment Method',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                                ),
                              ),
                              Text(
                                '🏦 BNI',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Virtual Account Number',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.darkOnSurface : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Meet Patel',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey[400],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Payment Method',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.darkOnSurface : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '\$564',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey[400],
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
                              color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey[500],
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
                      builder: (context) => const PaymentSuccessScreen()),
                ),
              )),
          const SizedBox(height: 20),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: Container(
        decoration: isDark
            ? const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                    Color(0xFF2D2D2D),
                    Color(0xFF1F1F1F),
                  ],
                  stops: [0.7303, 1.0],
                ),
              )
            : const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                    Color(0xFFCF4233),
                    Color(0xFF902F24),
                  ],
                  stops: [0.7303, 1.0],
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
                    color: isDark ? AppColors.darkSurface : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      // Success Icon
                      Image.asset('assets/SuccessIcon.png'),
                      const SizedBox(height: 24),
                      Text(
                        'Payment Success!',
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w600,
                          fontSize: 19.08,
                          height: 26.72 / 19.08,
                          letterSpacing: 0.0,
                          color: isDark ? AppColors.darkOnSurface : const Color(0xFF121212),
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Transaction Details
                      _buildDetailRow('References Number', '000085752257', isDark),
                      _buildDetailRow('Date', 'Mar 22, 2023', isDark),
                      _buildDetailRow('Time', '07:80 AM', isDark),
                      _buildDetailRow('Payment Method', 'Credit Card', isDark),
                      _buildDetailRow('Sender Name', 'Azna ijaz', isDark),
                      _buildDivider(isDark),
                      _buildDetailRow('Amount', 'IDR 1,000,000', isDark),
                      _buildDivider(isDark),
                      const Spacer(),
                      // Get PDF Receipt Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: isDark ? AppColors.darkPrimary : const Color(0xFFFFCDD2),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            backgroundColor: isDark 
                              ? AppColors.darkSurfaceVariant 
                              : const Color(0xFFFFF3F4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.download,
                                color: isDark ? AppColors.darkPrimary : const Color(0xFFD84339),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Get PDF Receipt',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? AppColors.darkPrimary : const Color(0xFFD84339),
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
                      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.darkPrimary : const Color(0xFFD84339),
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

  Widget _buildDetailRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkOnSurface : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[200],
      height: 1,
    );
  }
}

