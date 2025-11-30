import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../providers/calendar_provider.dart';
import 'ornamental_border_painter.dart';

class CalendarHeaderWidget extends ConsumerWidget {
  const CalendarHeaderWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calendarState = ref.watch(calendarProvider);
    
    return Container(
      height: AppDimensions.headerHeight,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primary.withOpacity(0.8),
            AppColors.accent.withOpacity(0.6),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.3),
            blurRadius: AppDimensions.shadowBlur,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: CustomPaint(
        painter: OrnamentalBorderPainter(
          primaryColor: AppColors.highlight,
          secondaryColor: AppColors.background,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Month and Year display
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.background.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppColors.highlight, width: 2),
                ),
                child: Text(
                  '${AppStrings.bengaliMonths[calendarState.currentMonth - 1]}, ${calendarState.currentYear}',
                  style: GoogleFonts.notoSerifBengali(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Navigation buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous month button
                  _buildNavigationButton(
                    context,
                    icon: Icons.arrow_back_ios,
                    onPressed: () {
                      ref.read(calendarProvider.notifier).goToPreviousMonth();
                    },
                  ),
                  
                  // Today button
                  _buildNavigationButton(
                    context,
                    text: AppStrings.today,
                    onPressed: () {
                      ref.read(calendarProvider.notifier).goToToday();
                    },
                  ),
                  
                  // Next month button
                  _buildNavigationButton(
                    context,
                    icon: Icons.arrow_forward_ios,
                    onPressed: () {
                      ref.read(calendarProvider.notifier).goToNextMonth();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
    BuildContext context, {
    IconData? icon,
    String? text,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: AppDimensions.buttonHeight,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.background.withOpacity(0.9),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: AppColors.secondary, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: text != null
              ? Text(
                  text,
                  style: GoogleFonts.notoSerifBengali(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                )
              : Icon(
                  icon,
                  color: AppColors.text,
                  size: AppDimensions.iconSize,
                ),
        ),
      ),
    );
  }
}