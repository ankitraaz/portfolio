import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_section.dart';
import '../widgets/gradient_text.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    final categories = <String, List<String>>{};
    for (var skill in AppData.skills) {
      categories.putIfAbsent(skill['category']!, () => []);
      categories[skill['category']]!.add(skill['name']!);
    }

    final categoryIcons = {
      'Languages': Icons.code_rounded,
      'Frameworks': Icons.widgets_rounded,
      'State Management': Icons.layers_rounded,
      'Backend & Cloud': Icons.cloud_rounded,
      'Tools': Icons.build_rounded,
    };

    final categoryColors = {
      'Languages': const Color(0xFF6C63FF),
      'Frameworks': const Color(0xFF00D2FF),
      'State Management': const Color(0xFFAC63FF),
      'Backend & Cloud': const Color(0xFFFF6B6B),
      'Tools': const Color(0xFF00E676),
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryMid, AppColors.primaryDark],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          AnimatedSection(child: _sectionHeader()),
          const SizedBox(height: 50),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: categories.entries.map((entry) {
                final color = categoryColors[entry.key] ?? AppColors.accent;
                final icon = categoryIcons[entry.key] ?? Icons.code;
                return AnimatedSection(
                  delay: Duration(
                    milliseconds:
                        200 + categories.keys.toList().indexOf(entry.key) * 150,
                  ),
                  child: _SkillCategory(
                    title: entry.key,
                    skills: entry.value,
                    icon: icon,
                    color: color,
                    isMobile: isMobile,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader() {
    return Column(
      children: [
        const Text('⚙️', style: TextStyle(fontSize: 36)),
        const SizedBox(height: 12),
        GradientText(
          'Technical Skills',
          style: GoogleFonts.outfit(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: 3,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _SkillCategory extends StatelessWidget {
  final String title;
  final List<String> skills;
  final IconData icon;
  final Color color;
  final bool isMobile;

  const _SkillCategory({
    required this.title,
    required this.skills,
    required this.icon,
    required this.color,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: isMobile ? null : 320,
      width: isMobile ? double.infinity : 220,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              AppColors.cardBg.withValues(alpha: 0.6),
              AppColors.surfaceDark.withValues(alpha: 0.4),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.15),
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 6,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: skills.map((s) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.primaryDark.withValues(alpha: 0.6),
                    border: Border.all(color: color.withValues(alpha: 0.25)),
                  ),
                  child: Text(
                    s,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
