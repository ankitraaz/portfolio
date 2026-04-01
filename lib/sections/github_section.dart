import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_section.dart';
import '../widgets/gradient_text.dart';

class GithubSection extends StatelessWidget {
  const GithubSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      color: AppColors.primaryDark,
      child: Column(
        children: [
          AnimatedSection(child: _sectionHeader()),
          const SizedBox(height: 20),
          AnimatedSection(
            delay: const Duration(milliseconds: 100),
            child: TextButton.icon(
              onPressed: () =>
                  launchUrl(Uri.parse('https://github.com/ankitraaz')),
              icon: const Icon(
                Icons.open_in_new_rounded,
                size: 16,
                color: AppColors.accent,
              ),
              label: Text(
                'View All on GitHub',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Wrap(
              spacing: 14,
              runSpacing: 14,
              alignment: WrapAlignment.center,
              children: List.generate(
                AppData.githubRepos.length,
                (i) => AnimatedSection(
                  delay: Duration(milliseconds: 100 + i * 60),
                  child: _RepoChip(repo: AppData.githubRepos[i]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader() {
    return Column(
      children: [
        const Text('📂', style: TextStyle(fontSize: 36)),
        const SizedBox(height: 12),
        GradientText(
          'GitHub Repositories',
          style: GoogleFonts.outfit(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '20+ public repositories',
          style: GoogleFonts.inter(
            fontSize: 15,
            color: AppColors.textSecondary,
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

class _RepoChip extends StatefulWidget {
  final Map<String, String> repo;
  const _RepoChip({required this.repo});

  @override
  State<_RepoChip> createState() => _RepoChipState();
}

class _RepoChipState extends State<_RepoChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(widget.repo['url']!)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: _hovered
                ? AppColors.primaryGradient
                : LinearGradient(
                    colors: [
                      AppColors.cardBg.withValues(alpha: 0.5),
                      AppColors.surfaceDark.withValues(alpha: 0.3),
                    ],
                  ),
            border: Border.all(
              color: _hovered
                  ? Colors.transparent
                  : AppColors.cardBorder.withValues(alpha: 0.3),
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.2),
                      blurRadius: 12,
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.repo['icon']!, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(
                widget.repo['displayName']!,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _hovered ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
