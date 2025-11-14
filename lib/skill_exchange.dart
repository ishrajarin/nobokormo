import 'package:flutter/material.dart';

// ------------------- Color Palette -------------------
const Color kLightBackground = Color(0xFFFFFFFF);
const Color kDarkText = Color(0xFF333333);
const Color kSubtitleText = Color(0xFF666666);
const Color kPrimaryCTA = Color(0xFF1B1A28);
const Color kCardSurface = Color(0xFFF7F7F7);
const Color kSuccessGreen = Color(0xFF4CAF50);
const Color kPrimaryBlue = Color(0xFF007AFF);

// ------------------- Skill Data -------------------
class Skill {
  final String name;
  final IconData icon;
  final Color iconColor;

  Skill(this.name, this.icon, this.iconColor);
}

final List<Skill> availableSkills = [
  Skill('Programming', Icons.laptop_mac_outlined, const Color(0xFF007AFF)),
  Skill('Design', Icons.palette_outlined, const Color(0xFFE57373)),
  Skill('Languages', Icons.language_outlined, const Color(0xFF4CAF50)),
  Skill('Public Speaking', Icons.mic_none_outlined, const Color(0xFF9C27B0)),
  Skill('Business', Icons.work_outline, const Color(0xFFFF9800)),
  Skill('Music', Icons.music_note_outlined, const Color(0xFF2196F3)),
  Skill('Photography', Icons.photo_camera_outlined, const Color(0xFF607D8B)),
  Skill('Writing', Icons.edit_note_outlined, const Color(0xFFFF5722)),
  Skill('Cooking', Icons.restaurant_outlined, const Color(0xFF795548)),
  Skill('Fitness', Icons.fitness_center_outlined, const Color(0xFFCDDC39)),
  Skill('Data Science', Icons.bar_chart_outlined, const Color(0xFF4DB6AC)),
  Skill('Marketing', Icons.campaign_outlined, const Color(0xFFF06292)),
];

// ------------------- Data Models -------------------
class StatsItem {
  final String title;
  final String count;
  final IconData icon;
  final Color color;

  StatsItem(this.title, this.count, this.icon, this.color);
}

class ScheduledWorkshop {
  final String title;
  final String time;
  final String instructor;
  final bool isTeaching;

  ScheduledWorkshop({
    required this.title,
    required this.time,
    required this.instructor,
    required this.isTeaching,
  });
}

class RecommendedWorkshop {
  final String title;
  final String category;
  final String imagePath;

  RecommendedWorkshop({
    required this.title,
    required this.category,
    required this.imagePath,
  });
}

// ------------------- Main -------------------
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SkillXchange',
      theme: ThemeData(useMaterial3: true),
      home: const DarkLandingPage(),
    );
  }
}

// ------------------- Dark Landing Page -------------------
class DarkLandingPage extends StatelessWidget {
  const DarkLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryCTA,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              const Text(
                "Learn & Teach",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Unlock your potential. Inspire. Learn. Grow.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const SkillSelectionPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                        color: kPrimaryCTA,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- Skill Selection Page -------------------
class SkillSelectionPage extends StatefulWidget {
  const SkillSelectionPage({super.key});

  @override
  State<SkillSelectionPage> createState() => _SkillSelectionPageState();
}

class _SkillSelectionPageState extends State<SkillSelectionPage> {
  final Set<String> _selectedSkills = {};

  void _toggleSkill(String skillName) {
    setState(() {
      if (_selectedSkills.contains(skillName)) {
        _selectedSkills.remove(skillName);
      } else {
        _selectedSkills.add(skillName);
      }
    });
  }

  void _onContinue() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            SkillAllSetPage(selectedSkills: _selectedSkills.toList()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isButtonEnabled = _selectedSkills.isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kLightBackground,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: kDarkText),
            onPressed: () => Navigator.pop(context)),
        title: const Text('Select Skills', style: TextStyle(color: kDarkText)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.8,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12),
                itemCount: availableSkills.length,
                itemBuilder: (context, index) {
                  final skill = availableSkills[index];
                  final isSelected = _selectedSkills.contains(skill.name);
                  return SkillCard(
                      skill: skill,
                      isSelected: isSelected,
                      onTap: () => _toggleSkill(skill.name));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isButtonEnabled ? _onContinue : null,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryCTA,
                      disabledBackgroundColor: kPrimaryCTA.withOpacity(0.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Text("Continue",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ------------------- Skill Card -------------------
class SkillCard extends StatelessWidget {
  final Skill skill;
  final bool isSelected;
  final VoidCallback onTap;

  const SkillCard(
      {super.key, required this.skill, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kLightBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isSelected ? kPrimaryCTA : Colors.grey.shade300,
              width: isSelected ? 2.5 : 1),
        ),
        child: Row(
          children: [
            Icon(skill.icon, color: skill.iconColor),
            const SizedBox(width: 8),
            Text(skill.name,
                style: TextStyle(
                    color: isSelected ? kPrimaryCTA : kDarkText,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

// ------------------- Skill All Set Page -------------------
class SkillAllSetPage extends StatelessWidget {
  final List<String> selectedSkills;
  const SkillAllSetPage({super.key, required this.selectedSkills});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kLightBackground,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: kDarkText),
            onPressed: () => Navigator.pop(context)),
        title: const Text('All Set', style: TextStyle(color: kDarkText)),
      ),
      backgroundColor: kLightBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: kSuccessGreen, width: 2),
                  color: kSuccessGreen.withOpacity(0.1),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.check, color: kSuccessGreen, size: 48),
              ),
              const SizedBox(height: 24),
              const Text("You're All Set!",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: kDarkText)),
              const SizedBox(height: 12),
              const Text("Ready to start your SkillXchange journey?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: kSubtitleText)),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            SkillDashboardPage(selectedSkills: selectedSkills),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryCTA,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Text("Go to Dashboard",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- Skill Dashboard Page -------------------
class SkillDashboardPage extends StatelessWidget {
  final List<String> selectedSkills;
  const SkillDashboardPage({super.key, required this.selectedSkills});

  @override
  Widget build(BuildContext context) {
    final List<StatsItem> stats = [
      StatsItem('Workshops\nAttended', '12', Icons.book_outlined, kPrimaryBlue),
      StatsItem('Workshops\nTaught', '5', Icons.people_outline, kSubtitleText),
      StatsItem('Badges\nEarned', '3', Icons.emoji_events_outlined, kSuccessGreen),
    ];

    final List<ScheduledWorkshop> schedule = [
      ScheduledWorkshop(
          title: 'Python for Data Science',
          time: 'Today, 4:00 PM',
          instructor: 'David Park',
          isTeaching: false),
      ScheduledWorkshop(
          title: 'Digital Marketing Basics',
          time: 'Wed, 7:00 PM',
          instructor: 'Lisa Zhang',
          isTeaching: true),
    ];

    final List<RecommendedWorkshop> recommendations = [
      RecommendedWorkshop(
          title: 'Building a Portfolio with React',
          category: 'Programming',
          imagePath: 'assets/images/react.png'),
      RecommendedWorkshop(
          title: 'Intro to Japanese: Hiragana',
          category: 'Languages',
          imagePath: 'assets/images/hiranga.jpeg'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kLightBackground,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: kDarkText),
            onPressed: () => Navigator.pop(context)),
        title: const Text('Dashboard', style: TextStyle(color: kDarkText)),
      ),
      backgroundColor: kLightBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Padding(padding: EdgeInsets.all(16.0), child: SearchBar()),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                  stats.map((e) => Expanded(child: StatsCard(item: e))).toList(),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SectionHeader(
                    title: 'Your Schedule',
                    onViewAll: () => debugPrint('View All Schedule')),
              ),
              const SizedBox(height: 8),
              ...schedule.map((e) => ScheduledWorkshopCard(workshop: e)).toList(),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SectionHeader(
                    title: 'Recommended for You',
                    onViewAll: () => debugPrint('View All Recommendations')),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: recommendations.length,
                  itemBuilder: (context, index) => Padding(
                    padding: EdgeInsets.only(
                        right: index == recommendations.length - 1 ? 0 : 16),
                    child: RecommendedCard(workshop: recommendations[index]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- Components -------------------
class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200)),
      child: Row(children: const [
        Icon(Icons.search, color: kSubtitleText),
        SizedBox(width: 8),
        Expanded(
          child: TextField(
            decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search workshops, skills, or instructors...',
                hintStyle: TextStyle(color: kSubtitleText)),
          ),
        )
      ]),
    );
  }
}

class StatsCard extends StatelessWidget {
  final StatsItem item;
  const StatsCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: kCardSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, color: item.color, size: 28),
          const SizedBox(height: 8),
          Text(item.count,
              style: TextStyle(
                  color: item.color, fontSize: 20, fontWeight: FontWeight.bold)),
          Text(item.title,
              style: const TextStyle(fontSize: 12, color: kSubtitleText, height: 1.2)),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;
  const SectionHeader({super.key, required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: kDarkText)),
      TextButton(
          onPressed: onViewAll,
          child: const Text('View All',
              style: TextStyle(color: kPrimaryBlue, fontWeight: FontWeight.w600))),
    ]);
  }
}

class ScheduledWorkshopCard extends StatelessWidget {
  final ScheduledWorkshop workshop;
  const ScheduledWorkshopCard({super.key, required this.workshop});

  @override
  Widget build(BuildContext context) {
    final statusText = workshop.isTeaching ? 'Teaching' : 'Enrolled';
    final statusColor = workshop.isTeaching ? kSuccessGreen : kPrimaryBlue;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            color: kLightBackground),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(workshop.title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold, color: kDarkText)),
                const SizedBox(height: 4),
                Text('${workshop.time} • with ${workshop.instructor}',
                    style: const TextStyle(fontSize: 14, color: kSubtitleText)),
              ]),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20)),
              child: Text(statusText,
                  style: TextStyle(
                      color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

class RecommendedCard extends StatelessWidget {
  final RecommendedWorkshop workshop;
  const RecommendedCard({super.key, required this.workshop});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
            color: kLightBackground),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(workshop.imagePath,
                  height: 120, width: double.infinity, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(workshop.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: kDarkText)),
                    const SizedBox(height: 4),
                    Text(workshop.category,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: kSubtitleText)),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}
