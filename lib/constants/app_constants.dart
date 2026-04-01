import 'package:flutter/material.dart';

class AppColors {
  // Primary gradient colors
  static const Color primaryDark = Color(0xFF0A0E21);
  static const Color primaryMid = Color(0xFF1A1A2E);
  static const Color surfaceDark = Color(0xFF16213E);
  static const Color accent = Color(0xFF6C63FF);
  static const Color accentLight = Color(0xFF7B74FF);
  static const Color accentGlow = Color(0xFF8B83FF);
  static const Color secondary = Color(0xFF00D2FF);
  static const Color secondaryGlow = Color(0xFF00E5FF);
  static const Color textPrimary = Color(0xFFEEEEEE);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color cardBg = Color(0xFF1E2A47);
  static const Color cardBorder = Color(0xFF2A3A5C);
  static const Color success = Color(0xFF00E676);
  static const Color warning = Color(0xFFFFAB40);
  static const Color gradientStart = Color(0xFF6C63FF);
  static const Color gradientEnd = Color(0xFF00D2FF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1E2A47), Color(0xFF16213E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppData {
  static const String name = 'Ankit Raaz';
  static const String title = 'Flutter & Python Developer';
  static const String email = 'ankitraaz@example.com';
  static const String github = 'https://github.com/ankitraaz';
  static const String linkedin = 'https://www.linkedin.com/in/ankit-raaz-344593210';

  static const String summary =
      'Results-driven Flutter & Python Developer with intense hands-on experience in building scalable, AI-powered mobile and web applications. Expert in solving complex cross-platform challenges, specifically engineering a unified monetization architecture (AdMob + AdSense) within a single codebase. Proficient in building high-performance backend APIs using FastAPI and integrating them with Firebase.';

  static const Map<String, dynamic> experience = {
    'role': 'Flutter & Python Developer Intern',
    'company': 'PurpleMerit',
    'location': 'Bangalore, India',
    'duration': 'May 2025 – Feb 2026',
    'highlights': [
      'Engineered a complex ad infrastructure supporting AdMob (Mobile) and AdSense (Web) in a single Flutter project using conditional imports.',
      'Designed and deployed asynchronous REST APIs using FastAPI (Python) to handle AI model inference, reducing response latency by 30%.',
      'Integrated Python-based AI Agents with Firebase Cloud Functions to automate content moderation, reducing manual workload by 40%.',
      'Refactored application state management to Riverpod, implementing strict Clean Architecture pattern.',
      'Managed CI/CD pipelines using GitHub Actions for automated testing and deployment.',
    ],
  };

  static const Map<String, dynamic> education = {
    'institution': 'Oriental Institute of Science and Technology, Bhopal',
    'duration': '2020 – 2024',
    'degree': 'B.Tech – Information Technology',
    'cgpa': '8.33 / 10',
  };

  static const List<Map<String, String>> skills = [
    {'name': 'Dart', 'category': 'Languages'},
    {'name': 'Python', 'category': 'Languages'},
    {'name': 'SQL', 'category': 'Languages'},
    {'name': 'C/C++', 'category': 'Languages'},
    {'name': 'Flutter', 'category': 'Frameworks'},
    {'name': 'FastAPI', 'category': 'Frameworks'},
    {'name': 'Provider', 'category': 'State Management'},
    {'name': 'Riverpod', 'category': 'State Management'},
    {'name': 'Firebase', 'category': 'Backend & Cloud'},
    {'name': 'Firestore', 'category': 'Backend & Cloud'},
    {'name': 'Cloud Functions', 'category': 'Backend & Cloud'},
    {'name': 'REST APIs', 'category': 'Backend & Cloud'},
    {'name': 'Razorpay', 'category': 'Backend & Cloud'},
    {'name': 'Stripe', 'category': 'Backend & Cloud'},
    {'name': 'Git', 'category': 'Tools'},
    {'name': 'GitHub Actions', 'category': 'Tools'},
    {'name': 'Clean Architecture', 'category': 'Tools'},
    {'name': 'Async Programming', 'category': 'Tools'},
  ];

  static const List<Map<String, dynamic>> projects = [
    {
      'name': 'AudioVerse',
      'subtitle': 'Premium Audiobooks Platform',
      'description':
          'Production-grade, subscription-based audiobooks platform with high-performance audio playback, offline downloads, voice search, kids mode, and secure monetization via Razorpay.',
      'tech': ['Flutter', 'Firebase', 'Razorpay', 'Python', 'Hive'],
      'features': [
        'Background audio playback with lock-screen controls',
        'Offline downloads with chunk-based HTTP streaming',
        'Voice search with real-time transcription',
        'Kids Mode with PIN-protected access',
        'Subscription-based monetization',
        'Python-based content automation pipeline',
      ],
      'isFeatured': true,
      'liveUrl': '',
      'liveLabel': '',
      'githubUrl': '',
      'status': '🚀 In Deployment',
    },
    {
      'name': 'ProdHunt',
      'subtitle': 'AI-Powered Product Discovery Platform',
      'description':
          'Comprehensive product discovery platform handling real-time user data and AI-curated content with unified cross-platform ad monetization.',
      'tech': ['Flutter', 'FastAPI', 'Firebase', 'AdMob/AdSense'],
      'features': [
        'Solved "One Codebase, Two Ad Networks" challenge',
        'FastAPI microservice for AI ranking algorithms',
        'Real-time user data handling',
      ],
      'isFeatured': true,
      'liveUrl': 'https://project-1-31624.web.app',
      'liveLabel': 'Live Demo',
      'githubUrl': '',
    },
    {
      'name': 'HeyBit',
      'subtitle': 'Habit Tracker & Community App',
      'description':
          'Feature-rich app blending Habit Tracking with Community Engagement, allowing users to share progress and explore global categories.',
      'tech': ['Flutter', 'Firebase Auth', 'Firestore', 'Analytics'],
      'features': [
        'Real-time Sync using Cloud Firestore',
        'Streak tracking and analytics across devices',
        'Secure Firestore Security Rules',
      ],
      'isFeatured': true,
      'liveUrl': 'https://play.google.com/store/apps/details?id=com.heybit.app',
      'liveLabel': 'Play Store',
      'githubUrl': '',
    },
  ];

  static const List<Map<String, String>> githubRepos = [
    {
      'name': 'auto_reply-fastapi-',
      'displayName': 'Auto Reply (FastAPI)',
      'description': 'Automated reply system built with FastAPI',
      'url': 'https://github.com/ankitraaz/auto_reply-fastapi-',
      'icon': '⚡',
    },
    {
      'name': 'SafeCred',
      'displayName': 'SafeCred',
      'description': 'Secure credentials management app',
      'url': 'https://github.com/ankitraaz/SafeCred',
      'icon': '🔐',
    },
    {
      'name': 'shopify',
      'displayName': 'Shopify Clone',
      'description': 'E-commerce app inspired by Shopify',
      'url': 'https://github.com/ankitraaz/shopify',
      'icon': '🛒',
    },
    {
      'name': 'waste-recycle---App',
      'displayName': 'Waste Recycle App',
      'description': 'Smart waste recycling solution',
      'url': 'https://github.com/ankitraaz/waste-recycle---App',
      'icon': '♻️',
    },
    {
      'name': 'doc_scanner---App',
      'displayName': 'Doc Scanner',
      'description': 'Document scanning application',
      'url': 'https://github.com/ankitraaz/doc_scanner---App',
      'icon': '📄',
    },
    {
      'name': 'qr_scanner---App',
      'displayName': 'QR Scanner',
      'description': 'QR code scanner application',
      'url': 'https://github.com/ankitraaz/qr_scanner---App',
      'icon': '📱',
    },
    {
      'name': 'meal',
      'displayName': 'Meal App',
      'description': 'Meal planning and recipe application',
      'url': 'https://github.com/ankitraaz/meal',
      'icon': '🍽️',
    },
    {
      'name': 'chat_app',
      'displayName': 'Chat App',
      'description': 'Real-time chat application',
      'url': 'https://github.com/ankitraaz/chat_app',
      'icon': '💬',
    },
    {
      'name': 'net_pulse',
      'displayName': 'Net Pulse',
      'description': 'Network monitoring tool',
      'url': 'https://github.com/ankitraaz/net_pulse',
      'icon': '🌐',
    },
    {
      'name': 'expense-tracker',
      'displayName': 'Expense Tracker',
      'description': 'Personal finance tracker app',
      'url': 'https://github.com/ankitraaz/expense-tracker',
      'icon': '💰',
    },
    {
      'name': 'screen-recording',
      'displayName': 'Screen Recording',
      'description': 'Screen recording utility',
      'url': 'https://github.com/ankitraaz/screen-recording',
      'icon': '🎥',
    },
    {
      'name': 'calendar-notify',
      'displayName': 'Calendar Notify',
      'description': 'Calendar notification system',
      'url': 'https://github.com/ankitraaz/calendar-notify',
      'icon': '📅',
    },
    {
      'name': 'basic_banking',
      'displayName': 'Basic Banking',
      'description': 'Basic banking application',
      'url': 'https://github.com/ankitraaz/basic_banking',
      'icon': '🏦',
    },
    {
      'name': 'basic_shopping',
      'displayName': 'Basic Shopping',
      'description': 'Shopping list application',
      'url': 'https://github.com/ankitraaz/basic_shopping',
      'icon': '🛍️',
    },
    {
      'name': 'ZoidMail',
      'displayName': 'ZoidMail',
      'description': 'Email client application',
      'url': 'https://github.com/ankitraaz/ZoidMail',
      'icon': '📧',
    },
  ];
}
