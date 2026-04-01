import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_constants.dart';
import '../widgets/gradient_text.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _floatController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic),
    );
    _slideAnimation = Tween<double>(begin: 60, end: 0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic),
    );
    _floatAnimation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Container(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primaryMid],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        children: [
          // Animated background particles
          ..._buildParticles(),

          // Gradient orbs
          Positioned(
            top: -100,
            right: -100,
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, _) => Transform.translate(
                offset: Offset(0, _floatAnimation.value),
                child: Container(
                  width: 400,
                  height: 400,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.accent.withValues(alpha: 0.15),
                        AppColors.accent.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -80,
            child: AnimatedBuilder(
              animation: _floatController,
              builder: (context, _) => Transform.translate(
                offset: Offset(0, -_floatAnimation.value),
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.secondary.withValues(alpha: 0.12),
                        AppColors.secondary.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Main content
          Center(
            child: AnimatedBuilder(
              animation: _fadeController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _slideAnimation.value),
                  child: Opacity(opacity: _fadeAnimation.value, child: child),
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 80),
                    // Greeting
                    Text(
                      '👋 Hello, I\'m',
                      style: GoogleFonts.inter(
                        fontSize: isMobile ? 18 : 22,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Name
                    GradientText(
                      AppData.name,
                      style: GoogleFonts.outfit(
                        fontSize: isMobile ? 42 : 72,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.5,
                        height: 1.1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    // Animated typing
                    SizedBox(
                      height: isMobile ? 36 : 48,
                      child: DefaultTextStyle(
                        style: GoogleFonts.inter(
                          fontSize: isMobile ? 20 : 28,
                          fontWeight: FontWeight.w300,
                          color: AppColors.textPrimary,
                        ),
                        child: AnimatedTextKit(
                          repeatForever: true,
                          pause: const Duration(milliseconds: 1500),
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'Flutter Developer',
                              speed: const Duration(milliseconds: 80),
                            ),
                            TypewriterAnimatedText(
                              'Python Backend Engineer',
                              speed: const Duration(milliseconds: 80),
                            ),
                            TypewriterAnimatedText(
                              'Clean Architecture Advocate',
                              speed: const Duration(milliseconds: 80),
                            ),
                            TypewriterAnimatedText(
                              'AI-Powered App Builder',
                              speed: const Duration(milliseconds: 80),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Description
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 650),
                      child: Text(
                        'Building scalable, AI-powered mobile & web applications with Flutter and Python',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: isMobile ? 14 : 17,
                          color: AppColors.textSecondary,
                          height: 1.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    // CTA Buttons
                    Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        _HeroCTAButton(
                          label: 'View Projects',
                          icon: Icons.rocket_launch_rounded,
                          isPrimary: true,
                          onTap: () {
                            final context2 = context;
                            Scrollable.ensureVisible(
                              context2,
                              alignment: 0.0,
                              duration: const Duration(milliseconds: 800),
                            );
                          },
                        ),
                        _HeroCTAButton(
                          label: 'GitHub',
                          icon: FontAwesomeIcons.github,
                          isPrimary: false,
                          onTap: () => launchUrl(Uri.parse(AppData.github)),
                        ),
                        _HeroCTAButton(
                          label: 'LinkedIn',
                          icon: FontAwesomeIcons.linkedin,
                          isPrimary: false,
                          onTap: () => launchUrl(Uri.parse(AppData.linkedin)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                    // Scroll indicator
                    AnimatedBuilder(
                      animation: _floatController,
                      builder: (context, _) => Transform.translate(
                        offset: Offset(0, _floatAnimation.value * 0.8),
                        child: Column(
                          children: [
                            Text(
                              'Scroll to explore',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.textSecondary.withValues(
                                  alpha: 0.5,
                                ),
                                letterSpacing: 3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: AppColors.accent.withValues(alpha: 0.5),
                              size: 28,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildParticles() {
    final random = Random(42);
    return List.generate(20, (i) {
      final top = random.nextDouble() * 900;
      final left = random.nextDouble() * 1200;
      final size = random.nextDouble() * 3 + 1;
      final opacity = random.nextDouble() * 0.3 + 0.05;
      return Positioned(
        top: top,
        left: left,
        child: AnimatedBuilder(
          animation: _floatController,
          builder: (context, _) => Transform.translate(
            offset: Offset(
              _floatAnimation.value * (random.nextBool() ? 1 : -1) * 0.5,
              _floatAnimation.value * (random.nextBool() ? 1 : -1) * 0.3,
            ),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (i.isEven ? AppColors.accent : AppColors.secondary)
                    .withValues(alpha: opacity),
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _HeroCTAButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isPrimary;
  final VoidCallback onTap;

  const _HeroCTAButton({
    required this.label,
    required this.icon,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  State<_HeroCTAButton> createState() => _HeroCTAButtonState();
}

class _HeroCTAButtonState extends State<_HeroCTAButton> {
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
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: widget.isPrimary ? AppColors.primaryGradient : null,
            border: !widget.isPrimary
                ? Border.all(
                    color: _hovered ? AppColors.accent : AppColors.cardBorder,
                    width: 1.5,
                  )
                : null,
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.3),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 18,
                color: widget.isPrimary
                    ? Colors.white
                    : (_hovered ? AppColors.accent : AppColors.textSecondary),
              ),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: widget.isPrimary
                      ? Colors.white
                      : (_hovered ? AppColors.accent : AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
