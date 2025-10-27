import 'package:flutter/material.dart';
import 'package:si_math/theme/app_colors.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // Show initial AI messages
    Future.delayed(Duration.zero, () {
      setState(() {
        _messages.addAll([
          ChatMessage(
            text:
                'Hi there SI Maths AI here! Need help with math questions, Tap a task you need help with or ask anything and i will help you out.',
            isUser: false,
          ),
          ChatMessage(
            text:
                'Answer all you homework questions.\n(Just ask me anything you like)',
            isUser: false,
          ),
          ChatMessage(
            text: 'Conversational AI\n(I can talk to you like a natural human)',
            isUser: false,
          ),
        ]);
      });
    });

    _textController.addListener(() {
      setState(() {
        _isTyping = _textController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_textController.text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        text: _textController.text,
        isUser: true,
      ));
    });

    // Simulate AI response
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _messages.add(ChatMessage(
          text: _getAIResponse(_textController.text),
          isUser: false,
        ));
      });
    });

    _textController.clear();
  }

  String _getAIResponse(String userMessage) {
    if (userMessage.toLowerCase().contains('apple') ||
        userMessage.toLowerCase().contains('sara')) {
      return '28 – 12 = 16\nSara has 16 apples left.';
    } else if (userMessage.toLowerCase().contains('chair') ||
        userMessage.toLowerCase().contains('classroom')) {
      return 'Chairs in 4 classrooms = 4 × 18 = 72\nAdd extra chairs: 72 + 25 = 97\nAnswer:\nThere are 97 chairs in total.';
    }
    return 'I\'m here to help! Please ask me a math question or take a picture of your problem.';
  }

  void _openCamera() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CameraScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Image.asset('assets/logo.png'),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Chat',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // Chat Messages
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildMessage(message, isDark),
                  );
                },
              ),
            ),

            // Input Area
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkScaffold : const Color(0xFFFAFAFA),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : const Color(0xFFFFFFFF),
                        border: Border.all(
                          color: isDark ? AppColors.darkSurfaceVariant : const Color(0xFFEBEBEB),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isDark 
                                ? Colors.black.withOpacity(0.3)
                                : const Color(0x1F222222),
                            offset: const Offset(0, 0),
                            blurRadius: 16,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        controller: _textController,
                        style: TextStyle(
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Ask me anything....',
                          border: InputBorder.none,
                          hintStyle: TextStyle(
                            color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                          ),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: _openCamera,
                    child: Image.asset(
                      'assets/camera.png',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessage(ChatMessage message, bool isDark) {
    if (message.isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(left: 50),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkPrimary : const Color(0xFFCF4233),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message.text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
              height: 1.4,
            ),
          ),
        ),
      );
    } else {
      return Align(
        alignment: Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(right: 50),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : const Color(0xFFFFFFFF),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message.text,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? AppColors.darkOnSurface : Colors.black87,
              height: 1.4,
            ),
          ),
        ),
      );
    }
  }
}

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({
    required this.text,
    required this.isUser,
  });
}

// Camera Screen
class CameraScreen extends StatefulWidget {
  const CameraScreen({Key? key}) : super(key: key);

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  bool _isCaptured = false;

  void _capturePhoto() {
    setState(() {
      _isCaptured = true;
    });

    // Simulate processing and navigate to result
    Future.delayed(const Duration(milliseconds: 1500), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MathResultScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera Preview (simulated with image)
          Positioned.fill(
            child: Opacity(
              opacity: 0.7,
              child: Image.network(
                'https://images.unsplash.com/photo-1596495577886-d920f1fb7238?w=800',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[800],
                ),
              ),
            ),
          ),

          // Top Bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.flash_off,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Center Frame
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Take a picture of a math problem',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: 300,
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _isCaptured
                      ? Container(
                          color: Colors.white.withOpacity(0.3),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),

          // Bottom Controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 32),
              color: Colors.black,
              child: Column(
                children: [
                  const Text(
                    'SIMath+',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFFD84339),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      GestureDetector(
                        onTap: _isCaptured ? null : _capturePhoto,
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                          ),
                          child: Container(
                            margin: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Icon(
                          Icons.photo_library_outlined,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Math Result Screen (after capturing photo)
class MathResultScreen extends StatelessWidget {
  const MathResultScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.arrow_back,
                      size: 28,
                      color: isDark ? AppColors.darkOnSurface : Colors.black,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Chat',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            // Chat Messages
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // User's captured image message
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(left: 50),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurfaceVariant : Colors.grey[300],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface : Colors.grey[400],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '3) 2x + xy\n   x(x - y)',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: isDark ? AppColors.darkOnSurface : Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // AI Analysis Response
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(right: 30),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: isDark 
                                ? Colors.black.withOpacity(0.3)
                                : Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Analysis:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.darkOnSurface : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'We have:\nx(2+yx(x-y))\\frac{2x + xy}{x(x - y)}\nx(x−y)x(x-y)2x+xy\n\nStep 1: Factor the numerator\nIn 2x×yx2x + xy2x+xy, we can take out xxxxxx as a common factor:\n2x+yx=(2+y)2x + xy = x(2 + y)2x+xy=x(2+y)\n\nStep 2: Rewrite the fraction\nx(2+y)x(x-y)\\frac{x(2 + y)}{x(x - y)}x(x-y)x(2+y)\n\nStep 3: Cancel the common xxx term\nx(2+y)x(x-y)=2+yx-y',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? AppColors.darkOnSurface : Colors.black87,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Final Answer:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isDark ? AppColors.darkOnSurface : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '2+yx-y\\frac{2 + y}{x - y}x-y2+y',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? AppColors.darkOnSurface : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Input Area
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkScaffold : const Color(0xFFFAFAFA),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : const Color(0xFFFFFFFF),
                        border: Border.all(
                          color: isDark ? AppColors.darkSurfaceVariant : const Color(0xFFEBEBEB),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isDark 
                                ? Colors.black.withOpacity(0.3)
                                : const Color(0x1F222222),
                            offset: const Offset(0, 0),
                            blurRadius: 16,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        style: TextStyle(
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Ask me anything....',
                          border: InputBorder.none,
                          hintStyle: TextStyle(
                            color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Image.asset("assets/camera.png"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
