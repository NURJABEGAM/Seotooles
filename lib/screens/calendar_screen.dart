import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../providers/calendar_provider.dart';
import '../providers/ad_provider.dart';
import '../widgets/calendar_header_widget.dart';
import '../widgets/week_day_header_widget.dart';
import '../widgets/calendar_cell_widget.dart';
import '../widgets/ad_banner_widget.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final calendarState = ref.watch(calendarProvider);
    
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.background.withOpacity(0.95),
              Colors.white.withOpacity(0.9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with month/year and navigation
              FadeTransition(
                opacity: _fadeAnimation,
                child: const CalendarHeaderWidget(),
              ),
              
              const SizedBox(height: 16),
              
              // Week day headers
              FadeTransition(
                opacity: _fadeAnimation,
                child: const WeekDayHeaderWidget(),
              ),
              
              const SizedBox(height: 8),
              
              // Calendar grid
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: _buildCalendarGrid(calendarState),
                ),
              ),
              
              // Ad banner at bottom
              const AdBannerWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarGrid(calendarState) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimensions.calendarPadding),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(
          color: AppColors.secondary.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          childAspectRatio: 1.0,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
        ),
        itemCount: calendarState.monthDates.length,
        itemBuilder: (context, index) {
          final date = calendarState.monthDates[index];
          
          return CalendarCellWidget(
            date: date,
            onTap: () {
              _handleDateTap(date);
            },
          );
        },
      ),
    );
  }

  void _handleDateTap(date) {
    if (date.day == 0) return; // Empty cell
    
    // Show date details or handle special actions
    if (date.isSpecialDay) {
      _showSpecialDayDialog(date);
    } else {
      _showDateSnackBar(date);
    }
  }

  void _showSpecialDayDialog(date) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'বিশেষ দিন',
            style: GoogleFonts.notoSerifBengali(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'তারিখ: ${date.bengaliDay} ${date.monthName}, ${date.bengaliYear}',
                style: GoogleFonts.notoSerifBengali(
                  fontSize: 16,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 8),
              if (date.specialDayName != null)
                Text(
                  'অনুষ্ঠান: ${date.specialDayName}',
                  style: GoogleFonts.notoSerifBengali(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _getSpecialDayColor(date.specialDayType),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'বন্ধ করুন',
                style: GoogleFonts.notoSerifBengali(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDateSnackBar(date) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'নির্বাচিত তারিখ: ${date.bengaliDay} ${date.monthName}',
          style: GoogleFonts.notoSerifBengali(
            color: AppColors.white,
          ),
        ),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Color _getSpecialDayColor(String? type) {
    switch (type) {
      case 'festival':
        return AppColors.green;
      case 'holiday':
        return AppColors.red;
      default:
        return AppColors.accent;
    }
  }
}