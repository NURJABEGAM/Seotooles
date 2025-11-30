import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';
import '../models/bengali_date.dart';
import '../providers/calendar_provider.dart';
import 'calendar_cell_painter.dart';

class CalendarCellWidget extends ConsumerWidget {
  final BengaliDate date;
  final VoidCallback? onTap;

  const CalendarCellWidget({
    Key? key,
    required this.date,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calendarState = ref.watch(calendarProvider);
    
    bool isToday = date.day == calendarState.today.day &&
                   date.month == calendarState.today.month &&
                   date.year == calendarState.today.year;
    
    bool isCurrentMonth = date.day != 0;
    
    return GestureDetector(
      onTap: isCurrentMonth ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.all(2),
        child: CustomPaint(
          painter: CalendarCellPainter(
            isToday: isToday,
            isSpecialDay: date.isSpecialDay,
            specialDayType: date.specialDayType,
            isCurrentMonth: isCurrentMonth,
          ),
          child: Center(
            child: !isCurrentMonth
                ? const SizedBox.shrink()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Bengali date number
                      Text(
                        date.bengaliDay,
                        style: GoogleFonts.notoSerifBengali(
                          fontSize: 18,
                          fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                          color: isToday 
                              ? AppColors.text 
                              : (date.isSpecialDay 
                                  ? _getSpecialDayColor(date.specialDayType)
                                  : AppColors.text),
                        ),
                      ),
                      
                      // Special day indicator
                      if (date.isSpecialDay && date.specialDayName != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                            decoration: BoxDecoration(
                              color: _getSpecialDayColor(date.specialDayType).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              date.specialDayName!,
                              style: GoogleFonts.notoSerifBengali(
                                fontSize: 8,
                                color: _getSpecialDayColor(date.specialDayType),
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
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