import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../widgets/common/footer.dart';
import '../widgets/common/nav_drawer.dart';
import '../widgets/common/navbar.dart';
import 'about_section.dart';
import 'contact_section.dart';
import 'experience_section.dart';
import 'hero_section.dart';
import 'projects_section.dart';
import 'skills_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool _isScrolled = false;
  String _activeSection = 'hero';

  final List<NavBarItemData> _navItems = const [
    NavBarItemData(label: 'Home', sectionKey: 'hero'),
    NavBarItemData(label: 'About', sectionKey: 'about'),
    NavBarItemData(label: 'Skills', sectionKey: 'skills'),
    NavBarItemData(label: 'Projects', sectionKey: 'projects'),
    NavBarItemData(label: 'Experience', sectionKey: 'experience'),
    NavBarItemData(label: 'Contact', sectionKey: 'contact'),
  ];

  final Map<String, GlobalKey> _sectionKeys = {
    'hero': GlobalKey(),
    'about': GlobalKey(),
    'skills': GlobalKey(),
    'projects': GlobalKey(),
    'experience': GlobalKey(),
    'contact': GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final bool scrolled = _scrollController.offset > 20;
    if (scrolled != _isScrolled) {
      setState(() {
        _isScrolled = scrolled;
      });
    }
  }

  void _scrollToSection(String keyName) {
    final String targetKey = keyName.toLowerCase() == 'home' ? 'hero' : keyName.toLowerCase();
    final GlobalKey? key = _sectionKeys[targetKey];

    if (key != null && key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
      setState(() {
        _activeSection = targetKey;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: NavDrawer(
        navItems: _navItems,
        activeSection: _activeSection,
        onNavItemTap: _scrollToSection,
      ),
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Scrollable Sections Body
          Scrollbar(
            controller: _scrollController,
            thumbVisibility: false,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: 72), // Offset for top sticky navbar
                  Container(
                    key: _sectionKeys['hero'],
                    child: HeroSection(
                      onContactTap: () => _scrollToSection('contact'),
                      onProjectsTap: () => _scrollToSection('projects'),
                    ),
                  ),
                  Container(
                    key: _sectionKeys['about'],
                    child: const AboutSection(),
                  ),
                  Container(
                    key: _sectionKeys['skills'],
                    child: const SkillsSection(),
                  ),
                  Container(
                    key: _sectionKeys['projects'],
                    child: const ProjectsSection(),
                  ),
                  Container(
                    key: _sectionKeys['experience'],
                    child: const ExperienceSection(),
                  ),
                  Container(
                    key: _sectionKeys['contact'],
                    child: const ContactSection(),
                  ),
                  // Footer widget
                  Footer(
                    onBackToTopTap: () => _scrollToSection('hero'),
                  ),
                ],
              ),
            ),
          ),

          // Sticky Top Navbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              navItems: _navItems,
              activeSection: _activeSection,
              onNavItemTap: _scrollToSection,
              isScrolled: _isScrolled,
            ),
          ),
        ],
      ),
    );
  }
}
