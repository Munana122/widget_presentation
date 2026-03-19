# Flutter Dark Theme Card Widget Showcase

A comprehensive Flutter application demonstrating Material Design 3 dark theme implementation with interactive card widgets.

## Features

### 🎴 Interactive Card Types
- **Vocabulary Flash Card**: 3D flip animation with translation practice
- **Word of the Day**: Hero card with functional Share and Add-to-deck buttons
- **Course Progress Cards**: Progress tracking with custom shadows
- **Horizontal Word Card**: Split layout with interactive like button
- **Elevation Showcase**: Material Design elevation system (0dp-24dp)

### 🎨 Design Highlights
- Custom dark theme with obsidian backgrounds
- Material Design 3 color scheme
- Progressive surface tinting
- Smooth animations and transitions
- Interactive state management

### 🛠️ Technical Implementation
- **StatefulWidget** for interactive elements
- **AnimationController** for 3D flip animations
- **ActionChip** with onPressed handlers
- **Transform** widgets for 3D effects
- **Custom ColorScheme** implementation

## Screenshots

The app showcases various card types in a scrollable interface with beautiful dark theme styling.

## Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Dart SDK
- Chrome browser (for web demo)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/widget_presentation.git
cd widget_presentation
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run -d chrome
```

## Project Structure

```
lib/
├── main.dart                 # Main application entry point
├── widgets/
│   ├── flash_vocabulary_card.dart
│   ├── word_of_day_card.dart
│   ├── course_progress_list.dart
│   ├── horizontal_word_card.dart
│   └── elevation_showcase_grid.dart
web/
├── index.html               # Web configuration
└── ...
```

## Key Features Demonstrated

### 1. 3D Flip Animation
```dart
Transform(
  alignment: Alignment.center,
  transform: Matrix4.identity()
    ..setEntry(3, 2, 0.001)
    ..rotateY(angle),
  child: showFront ? frontCard : backCard,
)
```

### 2. Interactive State Management
- Toggle buttons with visual feedback
- Snackbar confirmations
- Dynamic color changes
- Icon state transitions

### 3. Material Design 3 Implementation
- Custom color schemes
- Proper elevation handling
- Surface tinting
- Modern card styling

## Customization

### Theme Colors
Modify the color scheme in `main.dart`:
```dart
const primary = Color(0xFFFFC857);    // Golden yellow
const secondary = Color(0xFF7A90B8);  // Steel blue
const tertiary = Color(0xFF9B7BEA);   // Purple
```

### Card Content
Each card widget can be customized with different:
- Text content
- Colors
- Animations
- Interactive behaviors

## Browser Compatibility

Optimized for modern browsers with fallback fonts to prevent Google Fonts loading issues.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is open source and available under the [MIT License](LICENSE).

## Acknowledgments

- Flutter team for the amazing framework
- Material Design team for design guidelines
- Community contributors for inspiration

---

**Built with ❤️ using Flutter**