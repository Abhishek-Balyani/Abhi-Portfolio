import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'experience_model.dart';
import 'project_model.dart';

class QuickFact {
  final IconData icon;
  final String label;
  final String value;

  const QuickFact({
    required this.icon,
    required this.label,
    required this.value,
  });
}

class SkillItem {
  final String name;
  final IconData icon;

  const SkillItem({
    required this.name,
    required this.icon,
  });
}

class SkillCategory {
  final String title;
  final String description;
  final List<SkillItem> skills;

  const SkillCategory({
    required this.title,
    required this.description,
    required this.skills,
  });
}

class PortfolioData {
  static const String greeting = "Hello, I'm";
  static const String name = "Abhishek Balyani";

  static const List<String> roles = [
    "Flutter & Mobile Engineer",
    "iOS & Android Developer",
    "Cross-Platform Mobile Architect",
    "Flutter Web Specialist",
  ];

  static const String bio =
      "Software Engineer with 2+ years of hands-on expertise building production-grade mobile and web applications using Flutter, Dart, and scalable state management (GetX, Provider, BLoC, Riverpod).";

  // Contact Information
  static const String githubUrl = "https://github.com/Abhishek-Balyani";
  static const String linkedinUrl =
      "https://www.linkedin.com/in/abhishek-balyani-b03162339?utm_source=share_via&utm_content=profile&utm_medium=member_ios";
  static const String twitterUrl = "https://x.com/avi_rajpoot_27?s=11";
  static const String emailUrl = "mailto:abhishekbalyani8718@gmail.com";
  static const String displayEmail = "abhishekbalyani8718@gmail.com";
  static const String phoneUrl = "tel:+918219358718";
  static const String displayPhone = "+91 82193 58718";
  static const String location = "Chandigarh, India";

  // About Section Data
  static const String aboutTitle = "Building Production-Grade Mobile Apps with Flutter";

  static const String aboutBio =
      "I am a Flutter Engineer with 2+ years of experience delivering high-performance cross-platform applications. My core strength lies in clean architecture, API integration, offline-first data engines, and versatile state management expertise across GetX, BLoC, Provider, and Riverpod. I take pride in transforming complex business workflows into seamless, responsive mobile experiences.";

  static const String resumeUrl = "assets/resume.pdf";

  static const List<QuickFact> quickFacts = [
    QuickFact(
      icon: Icons.location_on_outlined,
      label: 'Location',
      value: 'Chandigarh, India',
    ),
    QuickFact(
      icon: Icons.work_history_outlined,
      label: 'Experience',
      value: '2+ Years Flutter Specialist',
    ),
    QuickFact(
      icon: Icons.layers_outlined,
      label: 'State Management',
      value: 'GetX, BLoC, Riverpod, Provider',
    ),
    QuickFact(
      icon: Icons.event_available_outlined,
      label: 'Availability',
      value: 'Open for Roles & Contracts',
    ),
  ];

  // Skills Section Data
  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      title: 'Mobile & Core Frameworks',
      description: 'Cross-platform app development & mobile engineering',
      skills: [
        SkillItem(name: 'Flutter (2+ Yrs)', icon: FontAwesomeIcons.flutter),
        SkillItem(name: 'Dart SDK', icon: Icons.code_rounded),
        SkillItem(name: 'Android / Kotlin', icon: FontAwesomeIcons.android),
        SkillItem(name: 'iOS / Swift', icon: FontAwesomeIcons.apple),
        SkillItem(name: 'Flutter Web', icon: FontAwesomeIcons.globe),
        SkillItem(name: 'REST APIs & Dio', icon: Icons.api_rounded),
        SkillItem(name: 'Socket.IO / WebSockets', icon: Icons.bolt_rounded),
        SkillItem(name: 'Hive & GetStorage', icon: Icons.storage_rounded),
      ],
    ),
    SkillCategory(
      title: 'State Management & Architecture',
      description: 'Reactive state management, clean architecture & design patterns',
      skills: [
        SkillItem(name: 'GetX', icon: Icons.layers_rounded),
        SkillItem(name: 'BLoC Pattern', icon: Icons.account_tree_rounded),
        SkillItem(name: 'Provider', icon: Icons.alt_route_rounded),
        SkillItem(name: 'Riverpod', icon: Icons.water_drop_rounded),
        SkillItem(name: 'Clean Architecture', icon: Icons.architecture_rounded),
        SkillItem(name: 'Repository Pattern', icon: Icons.schema_rounded),
      ],
    ),
    SkillCategory(
      title: 'Backend & Cloud Integrations',
      description: 'REST API Integration, Firebase Ecosystem & Cloud Services',
      skills: [
        SkillItem(name: 'REST API Integration (Dio)', icon: Icons.api_rounded),
        SkillItem(name: 'Firebase FCM (Push Notifications)', icon: FontAwesomeIcons.fire),
        SkillItem(name: 'Firebase Analytics & Crashlytics', icon: Icons.analytics_rounded),
        SkillItem(name: 'Firebase Firestore & Realtime DB', icon: FontAwesomeIcons.database),
        SkillItem(name: 'Supabase Integration', icon: Icons.cloud_sync_rounded),
      ],
    ),
    SkillCategory(
      title: 'Security, Tools & Engineering Practices',
      description: 'AES-256 cryptography, AWS S3, thermal printing, multi-language i18n & testing',
      skills: [
        SkillItem(name: 'AES-256 Payload Encryption', icon: Icons.security_rounded),
        SkillItem(name: 'AWS S3 Presigned Uploads', icon: FontAwesomeIcons.aws),
        SkillItem(name: 'Razorpay Payment Gateway', icon: FontAwesomeIcons.creditCard),
        SkillItem(name: 'Git & GitHub', icon: FontAwesomeIcons.github),
        SkillItem(name: 'easy_localization (i18n)', icon: Icons.translate_rounded),
        SkillItem(name: 'PDF & Thermal Printing', icon: Icons.print_rounded),
        SkillItem(name: 'Google Maps API', icon: FontAwesomeIcons.mapLocationDot),
        SkillItem(name: 'Unit & Widget Testing', icon: Icons.checklist_rounded),
        SkillItem(name: 'Performance Profiling', icon: Icons.speed_rounded),
      ],
    ),
  ];

  // Projects Section Data
  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'p1',
      title: 'Swoot Padel Ecosystem (Swoot Partners & Swoot Player Apps)',
      description:
          'An enterprise 2-app Flutter ecosystem for Padel sports clubs and players featuring real-time Socket.IO scoreboards across 4 players, dynamic court slot pricing, Americano/IPT tournament engines, Razorpay wallet auto-recovery, and thermal PDF printing.',
      longDescription:
          'Swoot Padel is a comprehensive 2-app sports technology ecosystem built with Flutter and Dart for Padel club operators and players. The suite includes Swoot Partners (a court management, bulk slot pricing, Americano/IPT tournament scheduling, and thermal PDF export platform) and Swoot Mobile (a player booking marketplace, 4-player real-time Socket.IO scoreboard, mid-match team shuffle engine, dynamic XP gamification system, and Razorpay wallet auto-recovery engine).',
      bulletPoints: [
        'Engineered a 2-application Flutter mobile ecosystem (Swoot Partners & Swoot Player Mobile) serving sports club operators, staff, and active players.',
        'Architected real-time WebSocket scoreboards using Socket.IO (socket_io_client), synchronizing live match points, set timers, and mid-match team shuffles instantly across 4 concurrent players.',
        'Built dynamic tournament scheduling & scoring engines supporting Americano round-robin dynamic pairings and IPT league leaderboards.',
        'Integrated Razorpay & Custom Digital Wallet Engine with a smart context-preservation algorithm auto-executing failed match join requests post-wallet top-up.',
        'Developed native PDF schedule export and wireless thermal printer spooling capabilities using pdf and printing packages.',
        'Implemented Firebase Cloud Messaging (FCM), Crashlytics, and background notifications using Dart entry points (@pragma(\'vm:entry-point\')).',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'GetX', 'Socket.IO', 'Razorpay & Wallet', 'Dio Interceptors', 'Hive DB', 'PDF & Thermal Printing', 'Firebase FCM'],
      imageUrl: 'assets/images/swoot_preview.png',
      appStoreUrl: 'https://apps.apple.com/in/app/swoot/id6747494631',
      playStoreOwnerUrl: 'https://play.google.com/store/apps/details?id=com.matchachapadel.app&hl=en_IN',
      appStoreOwnerUrl: 'https://apps.apple.com/in/app/swoot-partners/id6747496401',
      isFeatured: true,
      isFlagship: true,
    ),
    ProjectModel(
      id: 'p2',
      title: 'ParaClean — Holistic Health & Cleansing Tracker',
      description:
          'A cross-platform Flutter application for holistic health tracking, daily symptom logging, protocol planning, and interactive health analytics. Includes real-time FCM notifications, custom chart visualizations, and an educational resource library.',
      longDescription:
          'ParaClean is a comprehensive Flutter-based mobile application designed for holistic health management, cleanse tracking, and wellness optimization. The app empowers users to monitor their daily habits, track symptoms, plan dietary protocols, analyze health trends visually, and access an educational library on holistic wellness and safety.',
      bulletPoints: [
        'Developed a full-featured Flutter mobile application for tracking personal wellness, daily symptoms, fasting, and detox protocols.',
        'Architected clean code structure using GetX for scalable state management, dependency injection, and named route management.',
        'Implemented interactive data visualization dashboards with fl_chart and integrated Syncfusion calendar for protocol scheduling.',
        'Configured RESTful API networking using Dio with custom logging and error handling pipelines.',
        'Integrated Firebase Cloud Messaging (FCM) for background notification handling and Firebase Crashlytics for real-time monitoring.',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'GetX', 'Dio', 'Firebase FCM', 'fl_chart', 'Syncfusion'],
      isFeatured: true,
    ),
    ProjectModel(
      id: 'p3',
      title: 'SurveyHealth — Encrypted & Offline Health Survey App',
      description:
          'Cross-platform mobile application built with Flutter featuring AES-256 E2E payload encryption, Hive offline-first data synchronization, Dio interceptors, and GetX state management.',
      longDescription:
          'Developed SurveyHealth, a secure cross-platform Flutter application tailored for confidential field survey data collection. Built with a security-first approach, the app encrypts all network payloads using AES-256-CBC via custom Dio interceptors. Designed for remote environments, it incorporates an offline-first strategy with Hive database storage and an automated background synchronization engine triggered on connection recovery.',
      bulletPoints: [
        'Engineered an enterprise Flutter application for secure health survey collection, serving real-time and offline field environments.',
        'Implemented End-to-End AES-256-CBC API Payload Encryption using custom Dio network interceptors and dynamic IV generation to ensure total data confidentiality.',
        'Built an Offline-First Sync Engine using Hive DB and network state listeners, enabling zero-data-loss survey submissions during network outages.',
        'Architected scalable state management using GetX controllers and services, optimizing app performance and memory footprint.',
        'Integrated Firebase Cloud Messaging (FCM) and local notifications for real-time survey dispatches and alerts.',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'AES-256 Encryption', 'Hive DB', 'Dio Interceptors', 'GetX', 'Firebase FCM'],
      isFeatured: true,
    ),
    ProjectModel(
      id: 'p4',
      title: 'Ministère Catho. Miséricorde (MCM) — Global Media & Streaming App',
      description:
          'Production-ready Flutter application for global video streaming, live broadcasts, localized ministry events, and branch directories with GetX, S3 presigned URL file uploads, and dual-language (EN/FR) localization.',
      longDescription:
          'Architected and developed a production-ready Flutter application for global video streaming, live broadcasts, localized ministry events, and branch directories across international locations. Built with a scalable repository pattern, reactive GetX state management, S3 presigned file uploading, and full dual-language support (English & French).',
      bulletPoints: [
        'Architected scalable Flutter app architecture utilizing GetX state management and repository pattern for clean separation of UI and network layers.',
        'Integrated dynamic video streaming & live broadcasting using YouTube API with custom tree-structured filters for media by year, speaker, and topic.',
        'Engineered AWS S3 file upload workflow leveraging Presigned URLs via custom Dio HTTP client to securely upload user documents and media files.',
        'Implemented complete internationalization (i18n) supporting dynamic English and French localization using easy_localization.',
        'Enhanced reliability and monitoring by implementing Firebase Crashlytics for real-time crash reporting and custom connectivity status listeners.',
        'Optimized UI user experience with custom typography, SVG icons, and shimmer skeleton loading states (skeletonizer) during data fetching.',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'GetX', 'Dio', 'i18n (EN/FR)', 'AWS S3 Upload', 'YouTube API', 'Firebase'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.mcmcatholic.app',
      appStoreUrl: 'https://apps.apple.com/us/app/minist%C3%A8re-catho-mis%C3%A9ricorde/id6801453231',
      isFeatured: true,
    ),
    ProjectModel(
      id: 'p5',
      title: 'LifeSage — Health & Wearables Wellness Tracking App',
      description:
          'A secure, cross-platform Flutter health tracking app integrating Apple Health & Fitbit vitals, medication scheduling, lab report storage, and HIPAA-compliant data encryption.',
      longDescription:
          'LifeSage is a comprehensive mobile health and wellness management application built with Flutter and GetX. It aggregates vital health metrics from Apple Health and Fitbit, enables medication tracking with local push reminders, and provides interactive health analytics charts. Built with privacy in mind, LifeSage features end-to-end AES-256 network payload encryption, a 15-minute inactivity session lock, and automated sensitive data blur protection.',
      bulletPoints: [
        'Developed LifeSage, a cross-platform Flutter health-tech application integrating Apple HealthKit and Fitbit APIs to track real-time health metrics (heart rate, sleep, steps).',
        'Architected end-to-end data security using AES-256-CBC payload encryption, secure local storage (flutter_secure_storage), and a 15-minute automated inactivity session lock.',
        'Designed an automated app lifecycle blur overlay to protect sensitive patient health information (PHI) whenever the app shifts to background execution.',
        'Implemented interactive health analytics dashboards utilizing fl_chart and built offline-first storage mechanisms using GetStorage.',
        'Integrated Firebase Cloud Messaging (FCM) and Flutter Local Notifications to deliver scheduled medication reminders and health alerts.',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'GetX', 'Apple HealthKit', 'Fitbit API', 'AES-256 Encryption', 'fl_chart', 'Firebase FCM'],
      imageUrl: 'assets/images/lifesage_preview.jpg',
      appStoreUrl: 'https://apps.apple.com/in/app/life-sage/id6761515142',
      isFeatured: true,
    ),
    ProjectModel(
      id: 'p6',
      title: 'Endoorphin — Multi-Role Fitness & Venue Ecosystem',
      description:
          'A comprehensive multi-role fitness and venue management platform empowering users to find local trainers/venues, enabling trainers to manage client schedules, and offering venue owners analytics dashboards with Google Maps & 13 languages.',
      longDescription:
          'Endoorphin is an all-in-one, multi-role Fitness, Sports & Wellness Platform built with Flutter. It connects fitness enthusiasts with certified personal trainers and sports venue owners in one seamless ecosystem. The platform serves three distinct user roles (Users, Trainers, and Venue Owners) with dedicated dashboards, real-time location services, interactive mapping, subscription management, and multi-language support across 13 languages.',
      bulletPoints: [
        'Developed Endoorphin, a multi-role sports & fitness ecosystem in Flutter serving Users, Trainers, and Venue Owners with dedicated dashboards and real-time mapping.',
        'Architected clean, scalable state management using GetX (Controllers, Dependency Bindings, Named Routing) and decoupled feature modules for high maintainability.',
        'Implemented real-time geolocation & mapping using google_maps_flutter and flutter_map with custom dark-mode styling for nearby venue and trainer discovery.',
        'Integrated robust networking with Dio, featuring automatic auth-token injection, custom interceptors, and centralized error handling.',
        'Engineered multi-language support across 13 locales using easy_localization and get_storage for seamless international user experience.',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'GetX', 'Google Maps API', 'Dio', 'i18n (13 Languages)', 'GetStorage'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=app.endorphin.com',
      isFeatured: true,
    ),
    ProjectModel(
      id: 'p7',
      title: 'Shivaay IMS — Enterprise Inventory & Supply Chain Mobile App',
      description:
          'An enterprise-grade cross-platform inventory management mobile application built with Flutter to track and manage end-to-end warehouse and supply-chain operations with role-based access control (Admin & Staff), live KPI analytics, and PDF reporting.',
      longDescription:
          'Shivaay Inventory Management System (SHIVAY_IMS_MOBILE) is an enterprise-grade cross-platform inventory management mobile application built using Flutter and Dart. Designed to streamline end-to-end warehouse and supply chain operations, the system governs everything from supplier procurement and opening stock baseline initialization to inventory transfers, barcode/SKU tracking, customer dispatches, and audit reporting. Connected to a centralized REST API backend with secure token persistence, it delivers a role-based access control (RBAC) architecture serving both Admin oversight and high-throughput Staff fulfillment workflows.',
      bulletPoints: [
        'Architected an enterprise Flutter mobile application with Role-Based Access Control (RBAC), providing dedicated workflows for Admin oversight and Staff operational fulfillment.',
        'Engineered real-time inventory lifecycle tracking covering product catalogs, barcode/SKU models, opening stock baselines, supplier stock-in receiving, and dispatch verification.',
        'Built real-time operational dashboard feeds displaying live KPI metrics across active warehouses, products, dispatches, and categorized stock health (In Stock, Low Stock, Out of Stock).',
        'Designed interactive stock vs. dispatch analytics visualizations using fl_chart, paired with an integrated PDF dispatch & invoice viewer powered by syncfusion_flutter_pdfviewer.',
        'Implemented secure session management using GetStorage and flutter_secure_storage alongside Dio HTTP client with custom logging and auth token interceptors.',
        'Integrated Firebase Cloud Messaging (FCM) & local notifications for low-stock warnings, and connectivity_plus listeners with automatic network retry mechanisms.',
      ],
      category: 'Mobile',
      tags: ['Flutter', 'GetX', 'REST API (Dio)', 'RBAC Architecture', 'fl_chart', 'Syncfusion PDF', 'Firebase FCM', 'flutter_secure_storage'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.shivay.inventory&hl=en_IN',
      isFeatured: true,
    ),
  ];

  // Experience & Education Section Data
  static const List<ExperienceModel> experiences = [
    ExperienceModel(
      id: 'exp1',
      role: 'Flutter & Mobile Software Engineer',
      company: 'Production Mobile Apps & Engineering',
      location: 'India (Remote / Onsite)',
      period: '2024 - Present',
      bulletPoints: [
        'Completed 6 months of intensive professional Flutter & Dart software engineering training.',
        'Architected and deployed 7+ production mobile applications (Swoot Padel Ecosystem, ParaClean, SurveyHealth, MCM Mobile, LifeSage, Endoorphin, Shivaay IMS).',
        'Implemented robust state management (GetX, BLoC, Provider, Riverpod), AES-256 E2E payload encryption, Dio interceptors, Socket.IO WebSockets, and Firebase FCM services.',
      ],
      skillsUsed: ['Flutter', 'Dart', 'GetX', 'BLoC', 'Riverpod', 'Provider', 'Dio', 'Socket.IO', 'Firebase'],
    ),
    ExperienceModel(
      id: 'exp2',
      role: 'M.Sc. in Data Science & Artificial Intelligence',
      company: 'Postgraduate Degree',
      location: 'University Campus',
      period: '2021 - 2023',
      bulletPoints: [
        'Specialized in machine learning algorithms, statistical data analytics, predictive modeling, and intelligent systems.',
        'Applied data-driven problem solving and software design patterns to complex engineering problems.',
      ],
      skillsUsed: ['Data Science', 'Artificial Intelligence', 'Machine Learning', 'Python', 'Analytics'],
    ),
    ExperienceModel(
      id: 'exp3',
      role: 'Bachelor of Computer Applications (BCA)',
      company: 'Undergraduate Degree',
      location: 'University Campus',
      period: '2016 - 2019',
      bulletPoints: [
        'Built a strong foundation in Computer Science core principles: Object-Oriented Programming (OOP), Data Structures, Algorithms, and DBMS.',
        'Engineered early software development projects, database schema designs, and application logic.',
      ],
      skillsUsed: ['Computer Science', 'Data Structures', 'Algorithms', 'OOP', 'DBMS'],
    ),
  ];
}
