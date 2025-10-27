import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:si_math/theme/app_colors.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final List<LeaderboardUser> users = [
      LeaderboardUser(
        rank: 1,
        name: 'Azna987',
        level: 5466,
        medal: '🥇',
      ),
      LeaderboardUser(
        rank: 2,
        name: 'Brixy200',
        level: 5278,
        medal: '🥈',
      ),
      LeaderboardUser(
        rank: 3,
        name: 'Cynth3a',
        level: 5801,
        medal: '🥉',
      ),
      LeaderboardUser(
        rank: 4,
        name: 'DraxxonX',
        level: 6012,
        medal: '⭐',
      ),
      LeaderboardUser(
        rank: 5,
        name: 'Elaria12',
        level: 4900,
        medal: '⭐',
      ),
      LeaderboardUser(
        rank: 6,
        name: 'Fynalize',
        level: 6125,
        medal: '⭐',
      ),
      LeaderboardUser(
        rank: 7,
        name: 'GryphoRex',
        level: 6784,
        medal: '⭐',
      ),
      LeaderboardUser(
        rank: 8,
        name: 'Heliostorm',
        level: 7231,
        medal: '⭐',
      ),
      LeaderboardUser(
        rank: 9,
        name: 'Icarusflova',
        level: 7046,
        medal: '⭐',
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1F1F1F),
                    Color(0xFF2D2D2D),
                  ],
                )
              : const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFE69B7F),
                    Color(0xFFFFF3EF),
                  ],
                  stops: [0.0, 0.9322],
                ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'LEADERBOARD',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Look Boys',
                        fontSize: 24.0,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.normal,
                        height: 1.0,
                        letterSpacing: 1.44,
                        color: Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkPrimary : Colors.orange[400],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          '🎯',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Competition of the Week',
                      style: GoogleFonts.montserratAlternates(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w800,
                        height: 1.0,
                        letterSpacing: 0.0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : const Color(0xFFB53D32),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return LeaderboardCard(user: users[index]);
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class LeaderboardUser {
  final int rank;
  final String name;
  final int level;
  final String medal;

  LeaderboardUser({
    required this.rank,
    required this.name,
    required this.level,
    required this.medal,
  });
}

class LeaderboardCard extends StatelessWidget {
  final LeaderboardUser user;

  const LeaderboardCard({
    Key? key,
    required this.user,
  }) : super(key: key);

  Color _getCardColor(bool isDark) {
    if (isDark) {
      switch (user.rank) {
        case 1:
          return AppColors.darkPrimary.withOpacity(0.3);
        case 2:
          return Colors.blue[900]!.withOpacity(0.3);
        case 3:
          return Colors.orange[900]!.withOpacity(0.3);
        default:
          return AppColors.darkSurfaceVariant;
      }
    } else {
      switch (user.rank) {
        case 1:
          return Colors.yellow[200]!;
        case 2:
          return Colors.blue[200]!;
        case 3:
          return Colors.orange[200]!;
        default:
          return Colors.white;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: _getCardColor(isDark),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  user.rank.toString(),
                  style: GoogleFonts.luckiestGuy(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    height: 1.0,
                    letterSpacing: 0.0,
                    color: isDark ? AppColors.darkOnSurface : const Color(0xFF323232),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkPrimary : Colors.grey[400],
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: GoogleFonts.montserratAlternates(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      height: 1.0,
                      letterSpacing: 0.0,
                      color: isDark ? AppColors.darkOnSurface : const Color(0xFFA94337),
                    ),
                  ),
                  Text(
                    'LVL ${user.level}',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              user.medal,
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
