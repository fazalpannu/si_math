import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/Widget/PrimaryButton.dart';
import 'package:si_math/theme/app_colors.dart';

class ScreenNavigator extends StatefulWidget {
  const ScreenNavigator({Key? key}) : super(key: key);

  @override
  State<ScreenNavigator> createState() => _ScreenNavigatorState();
}

class _ScreenNavigatorState extends State<ScreenNavigator> {
  String currentScreen = 'main'; // 'main' or 'addition'
  bool showTopicView = false; // false = grades, true = topic

  void _navigateToAdditionGame() {
    setState(() {
      currentScreen = 'addition';
      showTopicView = false;
    });
  }

  void _toggleView(bool isTopicView) {
    setState(() {
      showTopicView = isTopicView;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: currentScreen == 'addition'
          ? const AdditionGameScreen()
          : MainScreen(
              showTopicView: showTopicView,
              onTopicSelect: _navigateToAdditionGame,
              onToggleView: _toggleView,
            ),
    );
  }
}

// Main Screen (Grades/Topic Selection)
class MainScreen extends StatelessWidget {
  final bool showTopicView;
  final VoidCallback onTopicSelect;
  final Function(bool) onToggleView;

  const MainScreen({
    Key? key,
    required this.showTopicView,
    required this.onTopicSelect,
    required this.onToggleView,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back Button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: GestureDetector(
                        onTap: () => Get.back(),
                        child: Icon(
                          Icons.arrow_back,
                          color: isDark ? AppColors.darkOnSurface : const Color(0xFF18181B),
                          size: 40,
                        ),
                      ),
                    ),
                    // Title
                    const Text(
                      'KUMATH',
                      style: TextStyle(
                        fontFamily: 'Look Boys',
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        fontSize: 36,
                        height: 1.2, // same as 120% line height
                        letterSpacing: 0.02, // equivalent to about 2%
                        color: const Color(
                            0xFFCF4233), // fallback color if CSS variable not used
                      ),
                      textAlign: TextAlign.center,
                    ),
                    // Placeholder for alignment
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 24),
                // Toggle Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkPrimary : const Color(0xFFCF4233),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => onToggleView(false),
                            child: Container(
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: !showTopicView
                                    ? (isDark ? AppColors.darkSurface : Colors.white)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Center(
                                child: Text(
                                  'GRADES',
                                  style: GoogleFonts.nunito(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16.82,
                                    height: 19.62 / 16.82,
                                    letterSpacing: 0.02,
                                    color: !showTopicView
                                        ? (isDark ? AppColors.darkPrimary : const Color(0xFFD84339))
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => onToggleView(true),
                            child: Container(
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: showTopicView
                                    ? (isDark ? AppColors.darkSurface : Colors.white)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Center(
                                child: Text(
                                  'TOPIC',
                                  style: GoogleFonts.nunito(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16.82,
                                    height: 19.62 / 16.82,
                                    letterSpacing: 0.02,
                                    color: showTopicView
                                        ? (isDark ? AppColors.darkPrimary : const Color(0xFFD84339))
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Grade Dropdown (only show when not in topic view)
                if (!showTopicView)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : const Color(0xFFEDEDED),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'KINDERGARTEN',
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w900,
                              fontStyle: FontStyle.normal,
                              fontSize: 16.82,
                              height: 19.62 / 16.82,
                              letterSpacing: 0.02,
                              color: isDark ? AppColors.darkPrimary : const Color(0xFFCF4233),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.keyboard_arrow_down,
                              color: isDark ? AppColors.darkPrimary : const Color(0xFFD84339)),
                        ],
                      ),
                    ),
                  ),
                if (!showTopicView) const SizedBox(height: 24),
                // Lesson Cards Grid
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.85,
                    children: [
                      _buildLessonCard(
                          '12  ÷  13', const Color(0xFFDC7301), 'assets/1.png'),
                      _buildLessonCard(
                          '12  ÷  13', const Color(0xFF43A601), 'assets/2.png'),
                      _buildLessonCard(
                          '12  ÷  13', const Color(0xFF004EA7), 'assets/3.png'),
                      _buildLessonCard(
                          '12  ÷  13', const Color(0xFF7504BB), 'assets/4.png'),
                      _buildLessonCard(
                          '12  ÷  13', const Color(0xFFDDC303), 'assets/5.png'),
                      _buildLessonCard(
                          '12  ÷  13', const Color(0xFFC40760), 'assets/6.png'),
                    ],
                  ),
                ),
              ],
            ),
            // Topic List Popup (shows over everything when topic view is active)
            if (showTopicView)
              Positioned(
                top: 132, // Position below toggle buttons
                left: 24,
                right: 24,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300]!
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDark 
                            ? Colors.black.withOpacity(0.3)
                            : Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildTopicItem(
                          'COUNTING',
                          'assets/plus.png',
                          Color(0xFFFF3B97),
                          Color(0xFFC0055D),
                          true,
                          onTopicSelect),
                      const Divider(height: 1),
                      _buildTopicItem(
                          'ADDITION',
                          'assets/addition.png',
                          Color(0xFF9B01FA),
                          Color(0xFF7203B6),
                          false,
                          onTopicSelect),
                      const Divider(height: 1),
                      _buildTopicItem(
                          'MULTIPLICATION',
                          'assets/multiplication.png',
                          Color(0xFFFAA401),
                          Color(0xFFDB7200),
                          false,
                          onTopicSelect),
                      const Divider(height: 1),
                      _buildTopicItem(
                          'SUBTRACTION',
                          'assets/sub.png',
                          Color(0xFF5FDB0C),
                          Color(0xFF41A200),
                          false,
                          onTopicSelect),
                      const Divider(height: 1),
                      _buildTopicItem(
                          'DIVISION',
                          'assets/division.png',
                          Color(0xFF01D5FA),
                          Color(0xFF0047A3),
                          false,
                          onTopicSelect),
                      const Divider(height: 1),
                      _buildTopicItem(
                          'FRACTION',
                          'assets/fraction.png',
                          Color(0xFFFBE32C),
                          Color(0xFFDBC100),
                          false,
                          onTopicSelect),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopicItem(
    String title,
    String assetIconPath, // New param: asset icon path
    Color gradientStartColor, // New param: gradient start color
    Color gradientEndColor, // New param: gradient end color
    bool isSelected,
    VoidCallback onTopicSelect,
  ) {
    return GestureDetector(
      onTap: () {
        if (title == 'COUNTING') {
          onTopicSelect();
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            // Gradient circular icon background
            Image.asset(
              assetIconPath,
              // optional tint
            ),
            const SizedBox(width: 12),

            // Gradient Text for "COUNTING"
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  gradientStartColor,
                  gradientEndColor,
                ],
              ).createShader(bounds),
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  height: 1.0,
                  letterSpacing: 0,
                  color: Colors.white, // required for ShaderMask
                ),
              ),
            ),

            const Spacer(),

            if (isSelected) Image.asset('assets/tick.png'),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonCard(String title, Color color, String backgroundImage) {
    return Center(
      child: Container(
        height: 138,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          image: DecorationImage(
            image: AssetImage(backgroundImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 12,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              // decoration: BoxDecoration(
              //   color: Colors.white.withOpacity(0.3),
              //   borderRadius: const BorderRadius.only(
              //     topLeft: Radius.circular(20),
              //     topRight: Radius.circular(20),
              //   ),
              // ),

              child: Center(
                child: Text(
                  '2 DIGIT + 2 DIGIT',
                  style: GoogleFonts.nunito(
                    color: Color(0xFFFFFFFF),
                    fontWeight: FontWeight.w900, // Nunito Black
                    fontSize: 14,
                    height: 1.0, // line-height 100%
                    letterSpacing: 0.0,
                    textStyle: const TextStyle(
                      fontStyle: FontStyle.normal,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: color,
                      fontFamily: 'Look Boys',
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                      fontSize: 24,
                      height: 1.0,
                      letterSpacing: 0.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Addition Game Screen
class AdditionGameScreen extends StatefulWidget {
  const AdditionGameScreen({Key? key}) : super(key: key);

  @override
  State<AdditionGameScreen> createState() => _AdditionGameScreenState();
}

class _AdditionGameScreenState extends State<AdditionGameScreen> {
  int? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark 
              ? const LinearGradient(
                  colors: [Color(0xFF1F1F1F), Color(0xFF2D2D2D)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [Color(0xFF1B4D3E), Color(0xFF2D5F4F)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => _showQuitDialog(context),
                      child: Image.asset("assets/back.png"),
                    ),
                    SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Addition',
                        style: TextStyle(
                          fontFamily: 'Look Boys',
                          fontWeight: FontWeight.w400,
                          fontSize: 36,
                          height: 1.0, // line-height: 100%
                          letterSpacing: 0.0,
                          color: Colors.white, // #FFFFFF
                          shadows: [
                            Shadow(
                              color: Colors.black,
                              offset:
                                  Offset(0, -0.91), // mimic inset shadow effect
                              blurRadius: 0,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Image.asset("assets/time.png"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Blackboard
              Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(32),
                  child: Image.asset("assets/board.png")),
              const SizedBox(height: 20),
              // Answer Options
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/7.png"),
                        const SizedBox(width: 16),
                        Image.asset("assets/three.png"),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/four.png"),
                        const SizedBox(width: 16),
                        Image.asset("assets/eight.png"),
                      ],
                    ),
                  ],
                ),
              ),
              Spacer(),
              // Next Button
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: PrimaryButton(
                      text: "Next",
                      onPressed: () {
                        _showCompletionModal(context);
                      })),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnswerButton(int number, bool isCorrect) {
    final isSelected = selectedAnswer == number;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedAnswer = number;
          });
        },
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: isSelected && isCorrect
                ? const Color(0xFFD84339)
                : (isSelected ? const Color(0xFFD84339) : Colors.white),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              number.toString(),
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showQuitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Are you sure you want to quit?',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Look Boys',
                  fontWeight: FontWeight.w400,
                  fontSize: 24,
                  height: 30 / 24, // line-height: 30px for 24px font size
                  letterSpacing: 0.04 * 24, // 4% of font size = ~0.96px
                  color: Color(0xFFCF4233), // #CF4233
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                      child: InkWell(
                    onTap: () {
                      Get.back();
                      Get.back();
                    },
                    child: Image.asset("assets/yes.png"),
                  )),
                  const SizedBox(width: 16),
                  Expanded(
                      child: InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset("assets/no.png"),
                  )),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCompletionModal(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const CompletionModal(),
    );
  }
}

// Completion Modal
class CompletionModal extends StatelessWidget {
  const CompletionModal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 60),
            padding: const EdgeInsets.fromLTRB(20, 80, 20, 24),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : const Color(0xFFFFF9E6),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isDark ? AppColors.darkPrimary : const Color(0xFFD4A574), 
                width: 3
              ),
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
                  children: const [
                    Text('🎉', style: TextStyle(fontSize: 32)),
                    SizedBox(width: 12),
                    Text(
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
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFC107),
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
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xFFFFD54F),
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Send report on whatsapp',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFFFC107),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B35), Color(0xFFFF8C42)],
                ),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('⭐', style: TextStyle(fontSize: 32)),
                  SizedBox(width: 8),
                  Column(
                    children: [
                      Text(
                        'Lesson 12',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                      ),
                      Text(
                        'COMPLETE',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 8),
                  Text('⭐', style: TextStyle(fontSize: 32)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
