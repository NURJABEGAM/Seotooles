# বাংলা ক্যালেন্ডার - Bengali Calendar Android App

A beautiful, user-friendly Bengali calendar Android app built with Flutter, featuring traditional aesthetic design and AdMob monetization.

## Features

### 🎨 Beautiful Traditional Design
- **Color Palette**: Golden (#D4A017), Brown (#8B4513), Orange-Red (#FF6B35), Cornsilk (#FFF8DC)
- **Ornamental Elements**: Floral mandala patterns, lotus motifs, auspicious symbols
- **Typography**: Traditional Bengali script fonts with handwritten feel
- **Visual Effects**: Gradients, embossed 3D effects, subtle glow animations
- **Calendar Grid**: 7x6 grid with embossed circular date cells
- **Today's Marker**: Golden sun symbol with rays

### 📅 Calendar Features
- **Bengali Calendar**: Full Bengali calendar with traditional months and days
- **Special Days**: Festival highlights (green dots) and holidays (red circles)
- **Navigation**: Easy month/year navigation with smooth animations
- **Quick Access**: One-tap navigation to today's date
- **Gestures**: Swipe gestures for month navigation
- **Date Selection**: Interactive date cells with visual feedback

### 💰 AdMob Monetization
- **Banner Ads**: Non-intrusive placement at bottom of screen
- **Interstitial Ads**: Between month transitions
- **Rewarded Ads**: For optional premium features
- **Test Ads**: Uses AdMob test IDs for development
- **Optimized Loading**: Prevents lag with strategic ad placement

### 🏗️ Architecture
- **State Management**: Riverpod for scalable state management
- **Clean Architecture**: Separation of concerns with modular code structure
- **Reusable Widgets**: Custom painted widgets for ornamental design
- **Provider Pattern**: Easy-to-extend for future features
- **Unit Tests**: Core logic testing included

## Tech Stack

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **Riverpod**: State management
- **Google Mobile Ads**: AdMob integration
- **CustomPaint**: Ornamental graphics and custom UI
- **Google Fonts**: Bengali typography
- **Intl**: Date formatting

## Setup Instructions

### Prerequisites
- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio or VS Code
- Android device/emulator (API level 21+)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd bengali_calendar
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure AdMob (Optional)**
   - Replace test AdMob IDs in `lib/constants/app_constants.dart` with your actual AdMob IDs
   - Update `android/app/src/main/AndroidManifest.xml` with your AdMob App ID

4. **Run the app**
   ```bash
   flutter run
   ```

### Build for Release

```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

## Project Structure

```
lib/
├── constants/
│   └── app_constants.dart          # Colors, strings, dimensions
├── models/
│   └── bengali_date.dart           # Bengali date model
├── providers/
│   ├── calendar_provider.dart      # Calendar state management
│   └── ad_provider.dart           # AdMob state management
├── screens/
│   └── calendar_screen.dart        # Main calendar screen
├── utils/
│   └── calendar_utils.dart         # Date conversion utilities
├── widgets/
│   ├── calendar_cell_painter.dart  # Custom cell painting
│   ├── calendar_cell_widget.dart   # Individual date cells
│   ├── calendar_header_widget.dart # Header with navigation
│   ├── week_day_header_widget.dart # Week day headers
│   ├── ornamental_border_painter.dart # Decorative borders
│   └── ad_banner_widget.dart       # AdMob banner widget
└── main.dart                       # App entry point
```

## Customization

### Colors and Themes
Modify `lib/constants/app_constants.dart` to customize:
- Color palette
- Font families
- Dimensions
- AdMob configuration

### Special Days
Update `lib/utils/calendar_utils.dart` to add:
- Festival dates
- Holidays
- Special events
- Regional variations

### Ornamental Design
Customize painters in `lib/widgets/`:
- `ornamental_border_painter.dart`: Border decorations
- `calendar_cell_painter.dart`: Date cell styling

## Future Enhancements

The app is designed with extensibility in mind:

- **Event Reminders**: Framework ready for push notifications
- **Multi-theme Support**: Easy to add new color themes
- **In-app Purchases**: Ready for premium features
- **Holiday Management**: Easy to add custom holidays
- **Regional Calendars**: Extensible for different Bengali calendar systems
- **Language Support**: Easy to add more languages

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
- Create an issue on GitHub
- Check the documentation
- Review the test files for usage examples

---

**Made with ❤️ for the Bengali community**