import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants/app_constants.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/experience_section.dart';
import 'sections/audioverse_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';
import 'sections/github_section.dart';
import 'sections/contact_section.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ankit Raaz | Flutter Developer Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.primaryDark,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();
  bool _showNavBar = false;
  bool _navExpanded = false;
  int _activeSection = 0;

  final List<GlobalKey> _sectionKeys = List.generate(8, (_) => GlobalKey());
  final List<String> _sectionNames = [
    'Home',
    'About',
    'Experience',
    'AudioVerse',
    'Projects',
    'Skills',
    'GitHub',
    'Contact',
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Show/hide floating nav
    final offset = _scrollController.offset;
    if (offset > 300 && !_showNavBar) {
      setState(() => _showNavBar = true);
    } else if (offset <= 300 && _showNavBar) {
      setState(() => _showNavBar = false);
    }

    // Determine active section
    for (int i = _sectionKeys.length - 1; i >= 0; i--) {
      final key = _sectionKeys[i];
      if (key.currentContext != null) {
        final box = key.currentContext!.findRenderObject() as RenderBox?;
        if (box != null) {
          final pos = box.localToGlobal(Offset.zero, ancestor: null);
          if (pos.dy <= 200) {
            if (_activeSection != i) setState(() => _activeSection = i);
            break;
          }
        }
      }
    }
  }

  void _scrollToSection(int index) {
    final key = _sectionKeys[index];
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutCubic,
      );
    }
    setState(() => _navExpanded = false);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          // Main scrollable content
          SingleChildScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _keyed(0, const HeroSection()),
                _keyed(1, const AboutSection()),
                _keyed(2, const ExperienceSection()),
                _keyed(3, const AudioverseSection()),
                _keyed(4, const ProjectsSection()),
                _keyed(5, const SkillsSection()),
                _keyed(6, const GithubSection()),
                _keyed(7, const ContactSection()),
              ],
            ),
          ),

          // Floating Navigation Bar
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            top: _showNavBar ? 16 : -80,
            left: 0,
            right: 0,
            child: Center(
              child: isMobile ? _buildMobileNav() : _buildDesktopNav(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _keyed(int index, Widget child) {
    return Container(key: _sectionKeys[index], child: child);
  }

  Widget _buildDesktopNav() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: AppColors.primaryDark.withValues(alpha: 0.85),
        border: Border.all(color: AppColors.cardBorder.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(_sectionNames.length, (i) {
          final isActive = _activeSection == i;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: _NavItem(
              label: _sectionNames[i],
              isActive: isActive,
              onTap: () => _scrollToSection(i),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMobileNav() {
    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() => _navExpanded = !_navExpanded),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: AppColors.primaryDark.withValues(alpha: 0.9),
              border: Border.all(
                color: AppColors.cardBorder.withValues(alpha: 0.3),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  _sectionNames[_activeSection],
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedRotation(
                  turns: _navExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 300),
          crossFadeState: _navExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: const SizedBox.shrink(),
          secondChild: Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.primaryDark.withValues(alpha: 0.95),
              border: Border.all(
                color: AppColors.cardBorder.withValues(alpha: 0.3),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(_sectionNames.length, (i) {
                return InkWell(
                  onTap: () => _scrollToSection(i),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 160,
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: _activeSection == i
                          ? AppColors.accent.withValues(alpha: 0.15)
                          : Colors.transparent,
                    ),
                    child: Text(
                      _sectionNames[i],
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: _activeSection == i
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: _activeSection == i
                            ? AppColors.accent
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: widget.isActive ? AppColors.primaryGradient : null,
            color: !widget.isActive && _hovered
                ? AppColors.cardBg.withValues(alpha: 0.5)
                : null,
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.w400,
              color: widget.isActive
                  ? Colors.white
                  : (_hovered
                        ? AppColors.textPrimary
                        : AppColors.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}
