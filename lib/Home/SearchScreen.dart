import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Home/CourseOverview.dart';
import 'package:si_math/Home/KuMath.dart';
import 'package:si_math/Widget/InviteFriend.dart';
import 'package:si_math/theme/app_colors.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String selectedTag = 'ui design';
  final List<String> tags = ['ui design', 'ux design', 'website design'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkScaffold : const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(
                      Icons.arrow_back,
                      size: 28,
                      color: isDark ? AppColors.darkOnSurface : Colors.black,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Search',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(
                      Icons.settings_outlined,
                      size: 28,
                      color: isDark ? AppColors.darkOnSurface : Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            // Search Bar with Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(12),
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
                      child: TextField(
                        style: TextStyle(
                          color: isDark ? AppColors.darkOnSurface : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search now...',
                          hintStyle: TextStyle(
                            color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          icon: Icon(
                            Icons.search, 
                            color: isDark ? AppColors.darkOnSurfaceVariant : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkPrimary : const Color(0xFFCF4233),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tags
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: tags.length,
                itemBuilder: (context, index) {
                  final tag = tags[index];
                  final isSelected = tag == selectedTag;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTag = tag;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (isDark ? AppColors.darkSurfaceVariant : const Color(0xFFFDF4F3))
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Text(
                              tag,
                              style: TextStyle(
                                color: isSelected
                                    ? (isDark ? AppColors.darkPrimary : const Color(0xFFCF4233))
                                    : (isDark ? AppColors.darkOnSurfaceVariant : Colors.grey),
                                fontWeight: isSelected
                                    ? FontWeight.w500
                                    : FontWeight.normal,
                              ),
                            ),
                            if (isSelected) ...[
                              const SizedBox(width: 8),
                              Icon(
                                Icons.close,
                                size: 16,
                                color: isDark ? AppColors.darkPrimary : const Color(0xFFCF4233),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Lessons List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildLessonCard(
                    'Learn Shapes',
                    'Intermediate / 28 lessons',
                    4.9,
                    '6h 30min',
                    'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=400',
                    false,
                    true,
                  ),
                  const SizedBox(height: 12),
                  _buildLessonCard(
                    'Learning Maths for Kids',
                    'Beginner / 24 lessons',
                    4.8,
                    '3h 42min',
                    'https://images.unsplash.com/photo-1509869175650-a1d97972541a?w=400',
                    false,
                    false,
                  ),
                  const SizedBox(height: 12),
                  _buildLessonCard(
                    'Addition for beginners',
                    'Advanced / 46 lessons',
                    4.6,
                    '8h 28min',
                    'https://images.unsplash.com/photo-1596495577886-d920f1fb7238?w=400',
                    true,
                    true,
                  ),
                  const SizedBox(height: 12),
                  _buildLessonCard(
                    'Learn to count from 1-100',
                    'Intermediate / 39 lessons',
                    4.9,
                    '2h 34min',
                    'https://images.unsplash.com/photo-1611532736597-de2d4265fba3?w=400',
                    false,
                    false,
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonCard(
    String title,
    String subtitle,
    double rating,
    String duration,
    String imageUrl,
    bool isHighlighted,
    bool isFavorite,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: () {
        // Handle card tap
        Get.to(() => const CourseOverviewScreen());
      },
      child: Container(
        decoration: BoxDecoration(
          color: isHighlighted 
              ? (isDark ? AppColors.darkPrimary : const Color(0xFFCF4233))
              : (isDark ? AppColors.darkSurface : Colors.white),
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
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isHighlighted 
                            ? Colors.white 
                            : (isDark ? AppColors.darkOnSurface : Colors.black),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: isHighlighted
                            ? Colors.white.withOpacity(0.9)
                            : (isDark ? AppColors.darkOnSurfaceVariant : Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 16,
                          color: isHighlighted
                              ? Colors.white
                              : const Color(0xFFFFC107),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isHighlighted 
                                ? Colors.white 
                                : (isDark ? AppColors.darkOnSurface : Colors.black87),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '·',
                          style: TextStyle(
                            color: isHighlighted
                                ? Colors.white.withOpacity(0.7)
                                : Colors.grey,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          duration,
                          style: TextStyle(
                            fontSize: 13,
                            color: isHighlighted
                                ? Colors.white.withOpacity(0.9)
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Favorite Icon
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isHighlighted
                      ? Colors.white.withOpacity(0.2)
                      : (isDark ? AppColors.darkSurfaceVariant : Colors.grey[100]),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite
                      ? (isHighlighted ? Colors.white : const Color(0xFFFF6B6B))
                      : (isHighlighted ? Colors.white : (isDark ? AppColors.darkOnSurfaceVariant : Colors.grey)),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
