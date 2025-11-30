class BengaliDate {
  final int day;
  final int month; // 1-12 (বৈশাখ to চৈত্র)
  final int year;
  final String weekDay;
  final bool isSpecialDay;
  final String? specialDayType; // 'festival', 'holiday', etc.
  final String? specialDayName;

  BengaliDate({
    required this.day,
    required this.month,
    required this.year,
    required this.weekDay,
    this.isSpecialDay = false,
    this.specialDayType,
    this.specialDayName,
  });

  String get monthName {
    const months = [
      'বৈশাখ', 'জ্যৈষ্ঠ', 'আষাঢ়', 'শ্রাবণ', 'ভাদ্র', 'আশ্বিন',
      'কার্তিক', 'অগ্রহায়ণ', 'পৌষ', 'মাঘ', 'ফাল্গুন', 'চৈত্র'
    ];
    return months[month - 1];
  }

  String get bengaliDay {
    const bengaliDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return day.toString().split('').map((digit) => bengaliDigits[int.parse(digit)]).join('');
  }

  String get bengaliYear {
    const bengaliDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    return year.toString().split('').map((digit) => bengaliDigits[int.parse(digit)]).join('');
  }

  BengaliDate copyWith({
    int? day,
    int? month,
    int? year,
    String? weekDay,
    bool? isSpecialDay,
    String? specialDayType,
    String? specialDayName,
  }) {
    return BengaliDate(
      day: day ?? this.day,
      month: month ?? this.month,
      year: year ?? this.year,
      weekDay: weekDay ?? this.weekDay,
      isSpecialDay: isSpecialDay ?? this.isSpecialDay,
      specialDayType: specialDayType ?? this.specialDayType,
      specialDayName: specialDayName ?? this.specialDayName,
    );
  }
}