import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFD4A017); // Golden
  static const Color secondary = Color(0xFF8B4513); // Brown
  static const Color accent = Color(0xFFFF6B35); // Orange-Red
  static const Color background = Color(0xFFFFF8DC); // Cornsilk
  static const Color text = Color(0xFF2F1B14); // Dark Brown
  static const Color highlight = Color(0xFFFFD700); // Gold
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color green = Color(0xFF228B22);
  static const Color red = Color(0xFFDC143C);
  static const shadow = Color(0x40000000);
}

class AppStrings {
  static const String appName = 'বাংলা ক্যালেন্ডার';
  static const String today = 'আজ';
  static const String goToToday = 'আজকের তারিখে';
  static const String previousMonth = 'আগের মাস';
  static const String nextMonth = 'পরের মাস';
  
  // Bengali month names
  static const List<String> bengaliMonths = [
    'বৈশাখ', 'জ্যৈষ্ঠ', 'আষাঢ়', 'শ্রাবণ', 'ভাদ্র', 'আশ্বিন',
    'কার্তিক', 'অগ্রহায়ণ', 'পৌষ', 'মাঘ', 'ফাল্গুন', 'চৈত্র'
  ];
  
  // Bengali week days
  static const List<String> bengaliWeekDays = [
    'রবি', 'সোম', 'মঙ্গল', 'বুধ', 'বৃহস্পতি', 'শুক্র', 'শনি'
  ];
  
  // English week days
  static const List<String> englishWeekDays = [
    'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'
  ];
}

class AppDimensions {
  static const double calendarCellSize = 48.0;
  static const double calendarPadding = 16.0;
  static const double headerHeight = 120.0;
  static const double borderRadius = 12.0;
  static const double borderWidth = 2.0;
  static const double shadowBlur = 8.0;
  static const double iconSize = 24.0;
  static const double buttonHeight = 48.0;
  static const double bannerAdHeight = 50.0;
}

class AppFonts {
  static const String kalpurush = 'Kalpurush';
  static const String notoSansBengali = 'NotoSansBengali';
}

class AdMobConfig {
  static const String testBannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';
  static const String testInterstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';
  static const String testRewardedAdUnitId = 'ca-app-pub-3940256099942544/5224354917';
  
  // Production IDs (to be replaced with actual AdMob IDs)
  static const String bannerAdUnitId = testBannerAdUnitId;
  static const String interstitialAdUnitId = testInterstitialAdUnitId;
  static const String rewardedAdUnitId = testRewardedAdUnitId;
}