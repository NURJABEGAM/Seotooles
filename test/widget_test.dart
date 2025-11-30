import 'package:flutter_test/flutter_test.dart';
import 'package:bengali_calendar/models/bengali_date.dart';
import 'package:bengali_calendar/utils/calendar_utils.dart';

void main() {
  group('BengaliDate Tests', () {
    test('BengaliDate should create correctly', () {
      final date = BengaliDate(
        day: 15,
        month: 1,
        year: 1431,
        weekDay: 'রবি',
        isSpecialDay: true,
        specialDayType: 'festival',
        specialDayName: 'নববর্ষ',
      );

      expect(date.day, 15);
      expect(date.month, 1);
      expect(date.year, 1431);
      expect(date.weekDay, 'রবি');
      expect(date.isSpecialDay, true);
      expect(date.specialDayType, 'festival');
      expect(date.specialDayName, 'নববর্ষ');
    });

    test('BengaliDate should format Bengali digits correctly', () {
      final date = BengaliDate(
        day: 25,
        month: 12,
        year: 1431,
        weekDay: 'শনি',
      );

      expect(date.bengaliDay, '২৫');
      expect(date.bengaliYear, '১৪৩১');
    });

    test('BengaliDate should return correct month name', () {
      final date = BengaliDate(
        day: 1,
        month: 1,
        year: 1431,
        weekDay: 'রবি',
      );

      expect(date.monthName, 'বৈশাখ');
    });
  });

  group('CalendarUtils Tests', () {
    test('Should convert English date to Bengali date', () {
      final englishDate = DateTime(2024, 4, 14); // Bengali New Year
      final bengaliDate = BengaliCalendarUtils.convertToBengaliDate(englishDate);

      expect(bengaliDate.month, 1); // Should be বৈশাখ
      expect(bengaliDate.day, 1); // Should be 1st day
    });

    test('Should get today\'s date', () {
      final today = BengaliCalendarUtils.getToday();
      
      expect(today.day, greaterThan(0));
      expect(today.day, lessThanOrEqualTo(30));
      expect(today.month, greaterThanOrEqualTo(1));
      expect(today.month, lessThanOrEqualTo(12));
      expect(today.year, greaterThan(0));
    });
  });
}