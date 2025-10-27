import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class LessonNavigator extends StatefulWidget {
  const LessonNavigator({Key? key}) : super(key: key);

  @override
  State<LessonNavigator> createState() => _LessonNavigatorState();
}

class _LessonNavigatorState extends State<LessonNavigator> {
  int currentScreen = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: Stack(
        children: [
          if (currentScreen == 0)
            CountingScreen(onNext: () {
              setState(() => currentScreen = 1);
            })
          else if (currentScreen == 1)
            ShapeScreen(onNext: () {
              setState(() => currentScreen = 2);
            })
          else if (currentScreen == 2)
            MultiplicationScreen(onNext: () {
              _showCompletionModal(context);
            }),
        ],
      ),
    );
  }

  void _showCompletionModal(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => LessonCompleteModal(
        onNext: () {
          Navigator.pop(context); // close modal
          setState(() => currentScreen = 0); // restart lessons
        },
      ),
    );
  }
}

// ✅ Lesson Complete Modal
// ✅ Lesson Complete Modal
class LessonCompleteModal extends StatelessWidget {
  final VoidCallback onNext;
  const LessonCompleteModal({Key? key, required this.onNext}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Main Card
          Container(
            margin: const EdgeInsets.only(top: 60),
            padding: const EdgeInsets.fromLTRB(20, 80, 20, 24),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : const Color(0xFFFFF9E6),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color:
                      isDark ? AppColors.darkPrimary : const Color(0xFFD4A574),
                  width: 3),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.5)
                      : Colors.brown.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Good job, Oliver!',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.darkOnSurface : Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Reward',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFFFF9800),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      'https://em-content.zobj.net/thumbs/120/apple/325/party-popper_1f389.png',
                      width: 40,
                      height: 40,
                      errorBuilder: (context, error, stackTrace) =>
                          const Text('🎉', style: TextStyle(fontSize: 32)),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      '10',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF9800),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // NEXT Button
                Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFC107), Color(0xFFFFD54F)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'NEXT',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Send Report Button
                Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: isDark
                            ? AppColors.darkPrimary
                            : const Color(0xFFFFD54F),
                        width: 2),
                  ),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isDark ? AppColors.darkSurface : Colors.white,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Send report on whatsapp',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkPrimary
                            : const Color(0xFFFFC107),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Orange Banner with Stars
          Positioned(
            top: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B35), Color(0xFFFF8C42)],
                ),
                borderRadius: BorderRadius.circular(100),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('⭐', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 8),
                  Column(
                    children: const [
                      Text(
                        'Lesson 12',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        'COMPLETE',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  const Text('⭐', style: TextStyle(fontSize: 32)),
                ],
              ),
            ),
          ),
          // Fox Character
          Positioned(
            bottom: -20,
            right: -20,
            child: Image.network(
              'https://em-content.zobj.net/thumbs/120/apple/325/fox_1f98a.png',
              width: 120,
              height: 120,
              errorBuilder: (context, error, stackTrace) =>
                  const Text('🦊', style: TextStyle(fontSize: 80)),
            ),
          ),
        ],
      ),
    );
  }
}

// ✅ Multiplication Screen
class MultiplicationScreen extends StatefulWidget {
  final VoidCallback onNext;
  const MultiplicationScreen({Key? key, required this.onNext})
      : super(key: key);

  @override
  State<MultiplicationScreen> createState() => _MultiplicationScreenState();
}

class _MultiplicationScreenState extends State<MultiplicationScreen> {
  int? selectedAnswer;
  bool showResult = false;
  final int correctAnswer = 12;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          // ✅ prevents overflow
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Icon(
                          Icons.arrow_back,
                          size: 28,
                          color:
                              isDark ? AppColors.darkOnSurface : Colors.black,
                        )),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _progress(true, isDark)),
                          const SizedBox(width: 8),
                          Expanded(child: _progress(true, isDark)),
                          const SizedBox(width: 8),
                          Expanded(child: _progress(true, isDark)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Bar

              const SizedBox(height: 32),
              // Questions
              _questionBox('4 x 4 = 16', isDark),
              const SizedBox(height: 16),
              _questionBox('3 x 4 = ?', isDark),
              const SizedBox(height: 32),
              // Character
              Image.network(
                'https://em-content.zobj.net/thumbs/120/apple/325/brain_1f9e0.png',
                width: 150,
                height: 150,
                errorBuilder: (context, error, stackTrace) =>
                    const Text('🧠', style: TextStyle(fontSize: 100)),
              ),
              const SizedBox(height: 32),
              // Answer Options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildAnswerOption(23, isDark),
                        const SizedBox(width: 16),
                        _buildAnswerOption(28, isDark),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildAnswerOption(12, isDark),
                        const SizedBox(width: 16),
                        _buildAnswerOption(78, isDark),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ✅ Show result (now visible!)
              if (showResult)
                _resultBox(selectedAnswer == correctAnswer, isDark),
              // Next Button
              Padding(
                padding: const EdgeInsets.only(
                    bottom: 16.0, right: 16.0, left: 16.0),
                child: PrimaryButton(text: "Next", onPressed: widget.onNext),
              )
              // PrimaryButton(text: text, onPressed: onPressed) --- IGNORE ---
            ],
          ),
        ),
      ),
    );
  }

  Widget _progress(bool active, bool isDark) => Container(
        height: 8,
        decoration: BoxDecoration(
          color: active
              ? (isDark ? AppColors.darkPrimary : const Color(0xFFE36254))
              : (isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]),
          borderRadius: BorderRadius.circular(4),
        ),
      );

  Widget _questionBox(String text, bool isDark) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkPrimary : const Color(0xFFFF9B6B),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );

  Widget _buildAnswerOption(int number, bool isDark) {
    final isSelected = selectedAnswer == number;
    final isCorrect = number == correctAnswer;
    final showIncorrect = showResult && isSelected && !isCorrect;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedAnswer = number;
            showResult = true;
          });
        },
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: showIncorrect
                ? const Color(0xFFD32F2F)
                : (isSelected
                    ? selectedAnswer == correctAnswer
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFD32F2F)
                    : (isDark ? AppColors.darkSurface : Colors.white)),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color:
                    isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!,
                width: 2),
          ),
          child: Center(
            child: Text(
              number.toString(),
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Colors.white
                    : (isDark ? AppColors.darkOnSurface : Colors.black),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ✅ fixed (removed Expanded)
  Widget _resultBox(bool correct, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: correct
            ? const Color(0xFF22C55E).withValues(alpha: 0.2)
            : const Color(0xFFDC0D28).withValues(alpha: 0.2),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Text(
        correct ? '✅ Correct!' : '❌ Incorrect\nCorrect answer = 12',
        textAlign: TextAlign.start,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: correct ? Color(0xFF22C55E) : Color(0xFFD32F2F),
        ),
      ),
    );
  }
}

class ShapeScreen extends StatefulWidget {
  final VoidCallback onNext;
  const ShapeScreen({Key? key, required this.onNext}) : super(key: key);

  @override
  State<ShapeScreen> createState() => _ShapeScreenState();
}

class _ShapeScreenState extends State<ShapeScreen> {
  int? selectedAnswer;
  bool showResult = false;
  final int correctAnswer = 8;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          // ✅ prevents overflow
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Icon(
                          Icons.arrow_back,
                          size: 28,
                          color:
                              isDark ? AppColors.darkOnSurface : Colors.black,
                        )),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _progress(true, isDark)),
                          const SizedBox(width: 8),
                          Expanded(child: _progress(true, isDark)),
                          const SizedBox(width: 8),
                          Expanded(child: _progress(false, isDark)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'How many sides does this shape have?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w500,
                    fontSize: 17.05,
                    height: 1.2,
                    letterSpacing: 0,
                    color: isDark
                        ? AppColors.darkOnSurface
                        : const Color(0xFF000000),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Questions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Image.asset(
                  'assets/shape.png',
                ),
              ),
              const SizedBox(height: 70),
              // Answer Options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildAnswerOption(23, isDark),
                        const SizedBox(width: 16),
                        _buildAnswerOption(28, isDark),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildAnswerOption(8, isDark),
                        const SizedBox(width: 16),
                        _buildAnswerOption(78, isDark),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ✅ Show result (now visible!)
              if (showResult)
                _resultBox(selectedAnswer == correctAnswer, isDark),
              // Next Button
              Padding(
                padding: const EdgeInsets.only(
                    bottom: 16.0, right: 16.0, left: 16.0),
                child: PrimaryButton(text: "Next", onPressed: widget.onNext),
              )
              // PrimaryButton(text: text, onPressed: onPressed) --- IGNORE ---
            ],
          ),
        ),
      ),
    );
  }

  Widget _progress(bool active, bool isDark) => Container(
        height: 8,
        decoration: BoxDecoration(
          color: active
              ? (isDark ? AppColors.darkPrimary : const Color(0xFFE36254))
              : (isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]),
          borderRadius: BorderRadius.circular(4),
        ),
      );

  Widget _questionBox(String text, bool isDark) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkPrimary : const Color(0xFFFF9B6B),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );

  Widget _buildAnswerOption(int number, bool isDark) {
    final isSelected = selectedAnswer == number;
    final isCorrect = number == correctAnswer;
    final showIncorrect = showResult && isSelected && !isCorrect;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedAnswer = number;
            showResult = true;
          });
        },
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: showIncorrect
                ? const Color(0xFFD32F2F)
                : (isSelected
                    ? selectedAnswer == correctAnswer
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFD32F2F)
                    : (isDark ? AppColors.darkSurface : Colors.white)),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color:
                    isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!,
                width: 2),
          ),
          child: Center(
            child: Text(
              number.toString(),
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Colors.white
                    : (isDark ? AppColors.darkOnSurface : Colors.black),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ✅ fixed (removed Expanded)
  Widget _resultBox(bool correct, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: correct
            ? const Color(0xFF22C55E).withValues(alpha: 0.2)
            : const Color(0xFFDC0D28).withValues(alpha: 0.2),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Text(
        correct ? '✅ Correct!' : '❌ Incorrect\nCorrect answer = 12',
        textAlign: TextAlign.start,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: correct ? Color(0xFF22C55E) : Color(0xFFD32F2F),
        ),
      ),
    );
  }
}

// ✅ Counting Screen
class CountingScreen extends StatelessWidget {
  final VoidCallback onNext;
  const CountingScreen({Key? key, required this.onNext}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(
                        Icons.arrow_back,
                        size: 28,
                        color: isDark ? AppColors.darkOnSurface : Colors.black,
                      )),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(child: _progress(true, isDark)),
                        const SizedBox(width: 8),
                        Expanded(child: _progress(false, isDark)),
                        const SizedBox(width: 8),
                        Expanded(child: _progress(false, isDark)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Progress

            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Count & fill the blank',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Connect each item from left column with the corresponding one on the right',
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color:
                      isDark ? AppColors.darkSurface : const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _buildCountRow('🐿️🐿️🐿️🐿️', '4', isDark),
                    const SizedBox(height: 20),
                    _buildCountRow('🐝🐝', '2', isDark),
                    const SizedBox(height: 20),
                    _buildCountRow('💜💜💜', '3', isDark),
                    const SizedBox(height: 20),
                    _buildCountRow('✏️✏️✏️✏️', '3', isDark),
                    const SizedBox(height: 20),
                    _buildCountRow('🍎🍎🍎🍎🍎', '5', isDark),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: PrimaryButton(text: "Next", onPressed: onNext),
            )
          ],
        ),
      ),
    );
  }

  Widget _progress(bool active, bool isDark) => Container(
        height: 8,
        decoration: BoxDecoration(
          color: active
              ? (isDark ? AppColors.darkPrimary : const Color(0xFFFF8A80))
              : (isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]),
          borderRadius: BorderRadius.circular(4),
        ),
      );

  Widget _buildCountRow(String emojis, String number, bool isDark) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(emojis, style: const TextStyle(fontSize: 28)),
        ),
        Expanded(
          flex: 2,
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkScaffold : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? AppColors.darkOnSurface : Colors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
