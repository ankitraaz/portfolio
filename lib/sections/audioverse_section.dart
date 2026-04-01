import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_section.dart';
import '../widgets/gradient_text.dart';
import '../widgets/glass_card.dart';

class AudioverseSection extends StatelessWidget {
  const AudioverseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final isTablet = screenWidth < 1100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryMid, const Color(0xFF0D1B2A)],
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
            child: isMobile || isTablet
                ? _buildMobileLayout(isMobile)
                : _buildDesktopLayout(),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader() {
    return Column(
      children: [
        const Text('🎧', style: TextStyle(fontSize: 36)),
        const SizedBox(height: 12),
        GradientText(
          'AudioVerse',
          style: GoogleFonts.outfit(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          gradient: const LinearGradient(
            colors: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Premium Audiobooks Platform',
          style: GoogleFonts.inter(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: 3,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildOverviewCard()),
        const SizedBox(width: 24),
        Expanded(child: _buildFeaturesGrid()),
      ],
    );
  }

  Widget _buildMobileLayout(bool isMobile) {
    return Column(
      children: [
        _buildOverviewCard(),
        const SizedBox(height: 24),
        _buildFeaturesGrid(),
      ],
    );
  }

  Widget _buildOverviewCard() {
    return AnimatedSection(
      delay: const Duration(milliseconds: 200),
      child: GlassCard(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
                    ),
                  ),
                  child: const Icon(
                    Icons.headphones_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Text(
                  'Project Overview',
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Production-grade, subscription-based audiobooks platform engineered for high-performance audio playback, scalable content operations, and secure monetization.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 24),
            _buildTechRow('Framework', 'Flutter (Dart)'),
            _buildTechRow('State', 'Provider'),
            _buildTechRow(
              'Backend',
              'Firebase (Auth, Firestore, Storage, Functions)',
            ),
            _buildTechRow('Audio', 'just_audio + audio_service'),
            _buildTechRow('Payments', 'Razorpay'),
            _buildTechRow('Storage', 'Hive (Offline)'),
            _buildTechRow('Automation', 'Python Pipeline'),
            const SizedBox(height: 20),
            // Platform status
            Text(
              'Platform Status',
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            _buildPlatformStatus(
              'Android',
              '✅ Production-ready',
              AppColors.success,
            ),
            _buildPlatformStatus(
              'iOS',
              '✅ Architecture-ready',
              AppColors.success,
            ),
            _buildPlatformStatus(
              'Web',
              '⚠ UI-responsive, functionality deferred',
              AppColors.warning,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTechRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.textSecondary.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlatformStatus(String platform, String status, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
          const SizedBox(width: 10),
          Text(
            '$platform — ',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Text(
              status,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesGrid() {
    final features = [
      _FeatureItem(
        Icons.play_circle_rounded,
        'Background Playback',
        'Lock-screen controls & background audio',
        const Color(0xFFFF6B6B),
      ),
      _FeatureItem(
        Icons.download_rounded,
        'Offline Downloads',
        'Chunk-based HTTP streaming downloads',
        const Color(0xFF4ECDC4),
      ),
      _FeatureItem(
        Icons.mic_rounded,
        'Voice Search',
        'Real-time speech-to-text discovery',
        const Color(0xFFFFE66D),
      ),
      _FeatureItem(
        Icons.child_care_rounded,
        'Kids Mode',
        'PIN-protected, age-filtered content',
        const Color(0xFFA78BFA),
      ),
      _FeatureItem(
        Icons.payment_rounded,
        'Subscriptions',
        'Razorpay-powered premium access',
        const Color(0xFF60A5FA),
      ),
      _FeatureItem(
        Icons.auto_awesome_rounded,
        'Smart Automation',
        'Python pipeline for content ops',
        const Color(0xFFF472B6),
      ),
    ];

    return AnimatedSection(
      delay: const Duration(milliseconds: 400),
      child: Column(
        children: List.generate(features.length, (i) {
          final f = features[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: f.color.withValues(alpha: 0.15),
                    ),
                    child: Icon(f.icon, color: f.color, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          f.title,
                          style: GoogleFonts.outfit(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          f.desc,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _FeatureItem {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;
  const _FeatureItem(this.icon, this.title, this.desc, this.color);
}
