# Mini Profiles App

A Flutter application that displays a list of user profiles from a bundled JSON file and allows users to navigate to detailed profile views.

## Features

- **Profiles List Screen**: Displays a vertical scrollable list of profile cards with circular profile images, name, age, and short bio
- **Profile Detail Screen**: Shows detailed information including large circular profile image, name, age, full bio, interest tags, and favorite button
- **Responsive Design**: Fully responsive UI that adapts to different screen sizes (phones, tablets, desktops) and orientations (portrait/landscape)
- **Error Handling**: Graceful handling of loading states, malformed JSON, and missing data with user-friendly error messages and retry functionality
- **Modern UI**: Clean and beautiful design with Material Design 3, circular profile images, and smooth navigation

## Requirements

- **Flutter SDK**: ^3.8.1
- **Dart SDK**: ^3.8.1
- **Platform Support**: Android, iOS, Web, Windows, macOS, Linux

## Quick Start

### Prerequisites
- Flutter SDK installed (version 3.8.1 or higher)
- Dart SDK (version 3.8.1 or higher)
- Android Studio / VS Code with Flutter extensions (optional but recommended)

### Setup Instructions

1. **Clone or extract the project** to your local machine

2. **Navigate to the project directory**:
   ```bash
   cd project
   ```

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Run the application**:
   ```bash
   flutter run
   ```

   Or use your IDE's run button (VS Code, Android Studio, etc.)

5. **Select a device** when prompted (emulator, physical device, or web browser)

## Project Structure

```
project/
├── assets/
│   └── profiles.json          # Profile data source
├── lib/
│   ├── models/
│   │   └── profile.dart       # Profile data model
│   ├── services/
│   │   └── profile_service.dart  # Service for loading JSON data
│   ├── screens/
│   │   ├── profiles_list_screen.dart    # List of profiles
│   │   └── profile_detail_screen.dart   # Profile detail view
│   └── main.dart              # App entry point
├── test/
│   └── profile_test.dart      # Unit tests
└── pubspec.yaml               # Dependencies and assets
```

## Architecture Decisions

### 1. **Separation of Concerns**
   - **Models**: Data structures with JSON serialization (`lib/models/`)
   - **Services**: Business logic and data loading (`lib/services/`)
   - **Screens**: UI components (`lib/screens/`)
   - This separation ensures maintainability and testability

### 2. **Null Safety**
   - All code follows Dart null safety standards
   - Default values provided for missing JSON fields to prevent crashes
   - Safe navigation and null checks throughout

### 3. **Error Handling**
   - Comprehensive error handling in `ProfileService`:
     - FormatException for malformed JSON
     - PlatformException for asset loading failures
     - Generic catch-all for unexpected errors
   - User-friendly error messages with retry functionality

### 4. **State Management**
   - Uses Flutter's built-in `StatefulWidget` for local state
   - Loading, error, and success states properly managed
   - Appropriate for the scope of this application

### 5. **UI/UX Design**
   - Material Design 3 components
   - Fully responsive design that adapts to:
     - **Phones** (< 600px width): Optimized single-column list layout
     - **Tablets** (600px - 1200px width): Enhanced spacing and larger fonts
     - **Desktop** (> 1200px width): Grid layout with constrained content width
   - Responsive font sizes, images, and spacing based on screen size
   - Landscape orientation support with adaptive layouts
   - Loading indicators during data fetch
   - Error states with retry option
   - Smooth navigation between screens
   - Image error handling with fallback UI
   - Circular profile images for modern look

### 6. **Data Source**
   - Profiles loaded from `assets/profiles.json`
   - No hardcoded data in Dart files
   - Easy to update by modifying JSON file

## Testing

### Running Tests

To run the unit tests:

```bash
flutter test
```

### Test Coverage

The project includes unit tests for the `Profile` model:
- JSON parsing with valid data
- Handling of missing/null fields
- JSON serialization (toJson)

To add more tests, create test files in the `test/` directory following the naming convention `*_test.dart`.

## Building the App

### Android
```bash
flutter build apk
```

### iOS
```bash
flutter build ios
```

### Web
```bash
flutter build web
```

## Assumptions

1. **Image URLs**: The app uses placeholder image URLs from `pravatar.cc`. In a production app, these would be replaced with actual profile images or local assets.

2. **Network Images**: The app assumes network connectivity for loading profile images. Error handling is in place for failed image loads.

3. **Minimum Interests**: The JSON data includes at least 3 interests per profile as required.

4. **Screen Sizes**: The UI is fully responsive and optimized for:
   - Mobile phones (portrait and landscape)
   - Tablets (portrait and landscape)
   - Desktop screens
   - Different screen densities and orientations

## Future Enhancements

- Add local image caching for profile pictures
- Implement pull-to-refresh functionality
- Add search/filter capabilities
- Implement favorite/bookmark profiles
- Add animations and transitions
- Support for dark mode
- Add more comprehensive test coverage

## Troubleshooting

### Issue: "Unable to load asset"
- Ensure `assets/profiles.json` exists in the `assets/` folder
- Verify `pubspec.yaml` includes the assets section
- Run `flutter pub get` and restart the app

### Issue: "No profiles available"
- Check that `profiles.json` has valid JSON structure
- Verify the JSON contains a "profiles" key with an array of profile objects

### Issue: Images not loading
- Check internet connectivity (images are loaded from external URLs)
- The app includes fallback UI for failed image loads

## License

This project is created for assignment purposes.
