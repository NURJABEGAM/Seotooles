import 'package:intl/intl.dart';
import '../models/bengali_date.dart';
import '../constants/app_constants.dart';

class BengaliCalendarUtils {
  static const int bengaliEraStart = 593; // Bengali era starts in 593 AD
  static const int bengaliNewYearDay = 14; // April 14 is typically Bengali New Year
  
  static BengaliDate convertToBengaliDate(DateTime englishDate) {
    // Simplified conversion - in reality, this would be more complex
    // accounting for lunar calendar variations
    int bengaliYear = englishDate.year - bengaliEraStart;
    
    // Approximate month calculation
    DateTime newYear = DateTime(englishDate.year, 4, 14);
    if (englishDate.month < 4 || (englishDate.month == 4 && englishDate.day < 14)) {
      bengaliYear--;
      newYear = DateTime(englishDate.year - 1, 4, 14);
    }
    
    int daysSinceNewYear = englishDate.difference(newYear).inDays;
    int bengaliMonth = (daysSinceNewYear ~/ 30) + 1;
    int bengaliDay = (daysSinceNewYear % 30) + 1;
    
    if (bengaliMonth > 12) {
      bengaliMonth = 12;
      bengaliDay = 30;
    }
    
    String weekDay = AppStrings.bengaliWeekDays[englishDate.weekday % 7];
    
    // Check for special days (simplified for demo)
    bool isSpecialDay = false;
    String? specialDayType, specialDayName;
    
    // Example special days (June 26 - green, June 28 - red as mentioned)
    if (englishDate.month == 6 && englishDate.day == 26) {
      isSpecialDay = true;
      specialDayType = 'festival';
      specialDayName = 'নববর্ষ'; // Example festival
    } else if (englishDate.month == 6 && englishDate.day == 28) {
      isSpecialDay = true;
      specialDayType = 'holiday';
      specialDayName = 'ছুটির দিন'; // Example holiday
    }
    
    return BengaliDate(
      day: bengaliDay,
      month: bengaliMonth,
      year: bengaliYear,
      weekDay: weekDay,
      isSpecialDay: isSpecialDay,
      specialDayType: specialDayType,
      specialDayName: specialDayName,
    );
  }
  
  static DateTime convertToEnglishDate(BengaliDate bengaliDate) {
    // Simplified reverse conversion
    int englishYear = bengaliDate.year + bengaliEraStart;
    int approximateDayOfYear = (bengaliDate.month - 1) * 30 + bengaliDate.day;
    
    DateTime newYear = DateTime(englishYear, 4, 14);
    return newYear.add(Duration(days: approximateDayOfYear));
  }
  
  static List<BengaliDate> getMonthDates(int year, int month) {
    List<BengaliDate> dates = [];
    DateTime firstDay = convertToEnglishDate(BengaliDate(day: 1, month: month, year: year, weekDay: ''));
    
    // Get the first day of the month week
    int firstWeekDay = firstDay.weekday % 7;
    
    // Add empty cells for days before month starts
    for (int i = 0; i < firstWeekDay; i++) {
      dates.add(BengaliDate(day: 0, month: month, year: year, weekDay: ''));
    }
    
    // Add all days of the month
    int daysInMonth = 30; // Bengali months typically have 30 days
    for (int day = 1; day <= daysInMonth; day++) {
      DateTime currentEnglishDate = convertToEnglishDate(BengaliDate(day: day, month: month, year: year, weekDay: ''));
      dates.add(convertToBengaliDate(currentEnglishDate));
    }
    
    // Fill remaining cells to complete 6 weeks
    while (dates.length < 42) {
      dates.add(BengaliDate(day: 0, month: month, year: year, weekDay: ''));
    }
    
    return dates;
  }
  
  static BengaliDate getToday() {
    return convertToBengaliDate(DateTime.now());
  }
}