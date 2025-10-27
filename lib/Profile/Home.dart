import 'package:flutter/material.dart';
import 'package:si_math/Home/DailyChallengeScreen.dart';
import 'package:si_math/Home/Dashboard.dart';
import 'package:si_math/Home/Leaderboard.dart';
import 'package:si_math/Payment/Payment.dart';
import 'package:si_math/Profile/ProfileScreen.dart';
import 'package:si_math/Profile/Setting.dart';
import 'package:si_math/Widget/CustomBottomBar.dart';
import 'package:si_math/chat/chat.dart';
import 'package:si_math/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreen createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  int _selectedIndex = 0;

  Widget _getScreen() {
    switch (_selectedIndex) {
      case 0:
        return DashboardScreen();
      case 1:
        return LeaderboardScreen(); // Replace with actual screen
      case 2:
        return ChatScreen(); // Replace with actual screen
      case 3:
        return ProfileScreen(); // Make sure to create this screen and import it
      default:
        return Center(
          child: Text(
            'Selected Index: $_selectedIndex',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SafeArea(
      child: Scaffold(
        backgroundColor: isDark ? AppColors.darkScaffold : Colors.white,
        body: _getScreen(),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
