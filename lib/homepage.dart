import 'package:flutter/material.dart';
import 'package:nobo_kormo/ambassador_registration_page.dart';
import 'package:nobo_kormo/hire_me.dart';
import 'package:nobo_kormo/internship_page.dart';
import 'package:nobo_kormo/job_page.dart';
import 'package:nobo_kormo/post_page.dart';
import 'package:nobo_kormo/skill_gap.dart';
import 'career_compass_page.dart';
import 'package:nobo_kormo/skill_exchange.dart';
import 'package:nobo_kormo/profile_page.dart';
import 'package:nobo_kormo/mart_page/mart.dart';
import 'resource_page.dart';
import 'filter_page.dart';

// Banner Images
final List<String> bannerImages = [
  'assets/images/katha.jpg',
  'assets/images/textile1.jpeg',
  'assets/images/poettery1.jpg',
  'assets/images/basketry1.jpg',
  'assets/images/bamboo1.jpg',
];

// Categories
final List<Map<String, String>> categories = [
  {'title': 'Hire me', 'image': 'assets/images/hire.png'},
  {'title': 'Jobs', 'image': 'assets/images/job.png'},
  {'title': 'Ambassador', 'image': 'assets/images/amba.png'},
  {'title': 'Project market', 'image': 'assets/images/project.png'},
  {'title': 'Resources', 'image': 'assets/images/resources.png'},
  {'title': 'Internship', 'image': 'assets/images/in.jpeg'},
  {'title': 'Filter job', 'image': 'assets/images/filter.jpeg'},
  {'title': 'Skill Gap', 'image': 'assets/images/filter.jpeg'},
  {'title': 'Learn & Teach', 'image': 'assets/images/learn.jpeg'},
];

// Category Page Mapping
final Map<String, Widget> categoryPages = {
  "Hire me": HireMePage(),
  "Jobs": JobPage(),
  "Ambassador": AmbassadorPage(),
  "Project market": MartPage(),
  "Resources": ResourcePage(),
  "Filter job": FilterOptionPage(),
  "Internship": InternshipPage(),
  "Skill Gap": SkillGapPage(),
  "Learn & Teach": DarkLandingPage(),
};

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: Colors.white,

      // --------------------- APP BAR ---------------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/images/logo.png',
                height: 32,
                errorBuilder: (context, err, stack) =>
                    Icon(Icons.image_not_supported)),
            SizedBox(width: 8),
            Text(
              'NoboKormo',
              style: TextStyle(
                  color: Colors.black, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black),
          SizedBox(width: 14),
          Icon(Icons.menu, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),

      // --------------------- BODY ---------------------
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: isWeb ? 80 : 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------------------- NAVIGATION BAR ---------------------
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Home Icon
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const HomeScreen()));
                      },
                      child: Icon(Icons.home, color: Colors.green),
                    ),

                    // Explore Icon
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                const CareerCompassPage()));
                      },
                      child:
                      Icon(Icons.explore, color: Colors.grey),
                    ),

                    // Add Post Icon
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const PostPage()));
                      },
                      child: Icon(Icons.add_circle_outline,
                          size: 32, color: Colors.grey),
                    ),

                    // Mart Icon
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const MartPage()));
                      },
                      child:
                      Icon(Icons.shop_2, color: Colors.grey),
                    ),

                    // Profile Icon
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                const ProfilePage()));
                      },
                      child:
                      Icon(Icons.person_outline, color: Colors.grey),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Divider(color: Colors.black54, thickness: 1, height: 1),
              ],
            ),

            SizedBox(height: 20),

            // --------------------- SEARCH BAR ---------------------
            TextField(
              decoration: InputDecoration(
                hintText: "Search Jobs",
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.tune),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            SizedBox(height: 20),

            // --------------------- BANNERS ---------------------
            SizedBox(
              height: isWeb ? 280 : 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: bannerImages.length,
                itemBuilder: (context, index) =>
                    bannerItem(bannerImages[index]),
              ),
            ),

            SizedBox(height: 20),

            Text("Category",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            categorySection(context),

            SizedBox(height: 20),

            // --------------------- CAREER COMPASS BOX ---------------------
            GestureDetector(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CareerCompassPage())),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    Icon(Icons.explore, color: Colors.deepOrange),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: const [
                          Text("Career Compass",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                          SizedBox(height: 4),
                          Text(
                              "Not sure about your career? Try our Career Compass!",
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54)),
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

  // --------------------- CATEGORY RESPONSIVE ---------------------
  Widget categorySection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    if (isWeb) {
      return GridView.builder(
        shrinkWrap: true,
        itemCount: categories.length,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: screenWidth > 1200
                ? 8
                : screenWidth > 800
                ? 6
                : 4,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16),
        itemBuilder: (_, index) {
          final cat = categories[index];
          return categoryItem(cat['title']!, cat['image']!, context);
        },
      );
    } else {
      return SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (_, index) {
            final cat = categories[index];
            return categoryItem(
                cat['title']!, cat['image']!, context);
          },
        ),
      );
    }
  }

  // --------------------- CATEGORY ITEM ---------------------
  Widget categoryItem(String title, String image, BuildContext context) =>
      GestureDetector(
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => categoryPages[title]!));
        },
        child: Container(
          width: 100,
          margin: EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2))
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(image, height: 32, width: 32),
              SizedBox(height: 6),
              Text(title,
                  style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      );

  // --------------------- BANNER ITEM ---------------------
  Widget bannerItem(String image) => Container(
    margin: EdgeInsets.only(right: 12),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child:
      Image.asset(image, width: 300, fit: BoxFit.cover),
    ),
  );
}
