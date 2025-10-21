import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:si_math/Home/Lesson.dart';

class CourseOverviewScreen extends StatefulWidget {
  const CourseOverviewScreen({Key? key}) : super(key: key);

  @override
  State<CourseOverviewScreen> createState() => _CourseOverviewScreenState();
}

class _CourseOverviewScreenState extends State<CourseOverviewScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FBFF),
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () { Get.back();},
                    child: const Icon(
                      Icons.arrow_back,
                      size: 28,
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Course Overview',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 28,
                      color:
                          isFavorite ? const Color(0xFFCF4233) : Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Video Thumbnail
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              'https://images.unsplash.com/photo-1596495577886-d920f1fb7238?w=800',
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                width: double.infinity,
                                height: 200,
                                color: Colors.grey[300],
                                child: const Icon(Icons.image, size: 50),
                              ),
                            ),
                          ),
                          Container(
                            width: 60,
                            height: 60,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.play_arrow,
                              color: Color(0xFFCF4233),
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Course Title and Info
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Addition for beginners',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                size: 16,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                '6h 30min',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                '·',
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                '28 lessons',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFDF4F3),
                                  border: Border.all(
                                    color: const Color(0xFFCF4233),
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: const [
                                    Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Color(0xFFFFA726),
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      '4.9',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFCF4233),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Tabs
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      child: TabBar(
                        controller: _tabController,
                        labelColor: const Color(0xFFCF4233),
                        unselectedLabelColor: Colors.grey,
                        labelStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        indicatorColor: const Color(0xFFCF4233),
                        indicatorWeight: 3,
                        tabs: const [
                          Tab(text: 'Lessons'),
                          Tab(text: 'Description'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tab Content
                    SizedBox(
                      height: 400,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          // Lessons Tab
                          _buildLessonsTab(),
                          // Description Tab
                          _buildDescriptionTab(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonsTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        _buildLessonItem(
          'Introduction to figma',
          '04:28 min',
          true,
          false,
        ),
        const SizedBox(height: 12),
        _buildLessonItem(
          'Understanding Interface',
          '06:12 min',
          false,
          false,
        ),
        const SizedBox(height: 12),
        _buildLessonItem(
          'Create first design project',
          '43:58 min',
          false,
          false,
        ),
        const SizedBox(height: 12),
        _buildLessonItem(
          'Prototyping the design',
          '32:45 min',
          false,
          true,
        ),
      ],
    );
  }

  Widget _buildLessonItem(
    String title,
    String duration,
    bool isCompleted,
    bool isLocked,
  ) {
    return InkWell(
      onTap: () {
        // Get.to(() => const LessonNavigator());
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isLocked ? Colors.grey[200] : const Color(0xFFCF4233),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.play_arrow,
                color: isLocked ? Colors.grey : Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isLocked ? Colors.grey : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    duration,
                    style: TextStyle(
                      fontSize: 13,
                      color: isLocked ? Colors.grey[400] : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isLocked ? Colors.grey[300] : const Color(0xFFCF4233),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
              'This beginner-friendly addition course is specially designed for toddlers aged 2–3, turning early math learning into a fun and memorable experience. Instead of plain numbers, children will be introduced to counting and basic addition through cute and friendly child-face characters that feel like their new friends.',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400, // Regular weight
                fontStyle: FontStyle.normal,
                fontSize: 16,
                height: 1.0, // line-height: 100%
                letterSpacing: 0.0,
                color: Color(0xFF27272A),
              )),
          SizedBox(height: 16),
          Text(
              'Each lesson is filled with colorful visuals, interactive activities, and playful stories that make learning feel like playtime. The engaging characters guide your child step-by-step, helping them understand foundational math concepts in a gentle, pressure-free way.',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400, // Regular weight
                fontStyle: FontStyle.normal,
                fontSize: 16,
                height: 1.0, // line-height: 100%
                letterSpacing: 0.0,
                color: Color(0xFF27272A),
              )),
        ],
      ),
    );
  }
}
