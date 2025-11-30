import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/bengali_date.dart';
import '../utils/calendar_utils.dart';

class CalendarState {
  final int currentYear;
  final int currentMonth;
  final BengaliDate today;
  final List<BengaliDate> monthDates;
  final bool isLoading;

  CalendarState({
    required this.currentYear,
    required this.currentMonth,
    required this.today,
    required this.monthDates,
    this.isLoading = false,
  });

  CalendarState copyWith({
    int? currentYear,
    int? currentMonth,
    BengaliDate? today,
    List<BengaliDate>? monthDates,
    bool? isLoading,
  }) {
    return CalendarState(
      currentYear: currentYear ?? this.currentYear,
      currentMonth: currentMonth ?? this.currentMonth,
      today: today ?? this.today,
      monthDates: monthDates ?? this.monthDates,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class CalendarNotifier extends StateNotifier<CalendarState> {
  CalendarNotifier() : super(_initialState());

  static CalendarState _initialState() {
    BengaliDate today = BengaliCalendarUtils.getToday();
    List<BengaliDate> monthDates = BengaliCalendarUtils.getMonthDates(today.year, today.month);
    
    return CalendarState(
      currentYear: today.year,
      currentMonth: today.month,
      today: today,
      monthDates: monthDates,
    );
  }

  void goToPreviousMonth() {
    if (state.currentMonth == 1) {
      state = state.copyWith(
        currentMonth: 12,
        currentYear: state.currentYear - 1,
        monthDates: BengaliCalendarUtils.getMonthDates(state.currentYear - 1, 12),
      );
    } else {
      state = state.copyWith(
        currentMonth: state.currentMonth - 1,
        monthDates: BengaliCalendarUtils.getMonthDates(state.currentYear, state.currentMonth - 1),
      );
    }
  }

  void goToNextMonth() {
    if (state.currentMonth == 12) {
      state = state.copyWith(
        currentMonth: 1,
        currentYear: state.currentYear + 1,
        monthDates: BengaliCalendarUtils.getMonthDates(state.currentYear + 1, 1),
      );
    } else {
      state = state.copyWith(
        currentMonth: state.currentMonth + 1,
        monthDates: BengaliCalendarUtils.getMonthDates(state.currentYear, state.currentMonth + 1),
      );
    }
  }

  void goToToday() {
    BengaliDate today = BengaliCalendarUtils.getToday();
    state = state.copyWith(
      currentYear: today.year,
      currentMonth: today.month,
      monthDates: BengaliCalendarUtils.getMonthDates(today.year, today.month),
    );
  }

  void refreshCalendar() {
    state = state.copyWith(
      monthDates: BengaliCalendarUtils.getMonthDates(state.currentYear, state.currentMonth),
    );
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, CalendarState>((ref) {
  return CalendarNotifier();
});