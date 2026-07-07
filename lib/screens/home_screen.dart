import 'package:flutter/material.dart';
import '../widgets/floating_nav_bar.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/skills_section.dart';
import '../sections/projects_section.dart';
import '../sections/experience_section.dart';
import '../sections/education_section.dart';
import '../sections/contact_section.dart';
import '../sections/ai_workflow_section.dart';
import '../widgets/footer.dart';
import 'loading_screen.dart';
import '../core/constants.dart';
import '../core/download_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(8, (_) => GlobalKey());
  int _activeIndex = 0;

  final List<String> _navItems = [
    "Home",
    "About",
    "Skills",
    "Projects",
    "Experience",
    "Education",
    "AI Workflow",
    "Contact"
  ];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _simulateLoading();
  }

  void _simulateLoading() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _onScroll() {
    // Basic logic to update active index based on scroll position
  }

  void _scrollToSection(int index) {
    setState(() => _activeIndex = index);
    final context = _sectionKeys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutQuart,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const LoadingScreen();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: Container(
          color: Theme.of(context).scaffoldBackgroundColor,
          padding: const EdgeInsets.only(top: 20, bottom: 10),
          alignment: Alignment.center,
          child: FloatingNavBar(
            items: _navItems,
            activeIndex: _activeIndex,
            onItemTap: _scrollToSection,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(
                  key: _sectionKeys[0],
                  onViewProjects: () => _scrollToSection(3),
                  onDownloadResume: () => downloadPdf(context),
                ),
                AboutSection(key: _sectionKeys[1]),
                SkillsSection(key: _sectionKeys[2]),
                ProjectsSection(key: _sectionKeys[3]),
                ExperienceSection(key: _sectionKeys[4]),
                EducationSection(key: _sectionKeys[5]),
                AIWorkflowSection(key: _sectionKeys[6]),
                ContactSection(key: _sectionKeys[7]),
                
                const Footer(), // Replaced inline footer with Footer widget
              ],
            ),
          ),
          // Scroll to top button
          Positioned(
            bottom: 30,
            right: 30,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: "msg_btn",
                  mini: true,
                  onPressed: () => _scrollToSection(7), // Scroll to Contact
                  backgroundColor: AppColors.accentPink,
                  child: const Icon(Icons.message, color: Colors.white),
                ),
                const SizedBox(height: 15),
                FloatingActionButton(
                  heroTag: "scroll_btn",
                  mini: true,
                  onPressed: () => _scrollToSection(0), // Scroll to Top
                  backgroundColor: AppColors.accentPurple,
                  child: const Icon(Icons.arrow_upward, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
