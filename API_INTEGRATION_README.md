# Portfolio with Weather API Integration

## Overview
This Flutter portfolio includes a **Weather API integration** as part of the midterm exam requirements. The app displays current weather information using the OpenWeatherMap API.

## API Integration Details

### Weather API Features
- **Real-time weather data** from OpenWeatherMap API
- **Current temperature** display in Celsius
- **Weather description** and conditions
- **Additional data**: Humidity, wind speed, "feels like" temperature
- **Fallback demo data** for demonstration purposes
- **Refresh functionality** to update weather data

### API Structure
```
lib/
├── models/
│   └── weather.dart          # Weather data model
├── services/
│   └── weather_service.dart  # API service class
├── widgets/
│   └── weather_widget.dart   # Weather display widget
└── main.dart                 # Main app with integration
```

### How to Get Your Own API Key (Optional)

1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Get your API key from the dashboard
4. Replace the `_apiKey` value in `lib/services/weather_service.dart`

```dart
// In weather_service.dart
static const String _apiKey = 'YOUR_API_KEY_HERE';
```

### Demo Mode
The app includes **demo weather data** that works without an API key, perfect for:
- Portfolio demonstrations
- Testing the UI components
- Showing API integration structure

### Weather Widget Location
The weather widget is integrated into the **About Me section** of the home page, displaying:
- Current temperature for Manila (demo)
- Weather conditions
- Humidity and wind speed
- Refresh button for updating data

## Running the Project

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run -d chrome
```

3. Navigate to the home page to see the weather widget in action!

## API Integration Proof
- ✅ HTTP package added to pubspec.yaml
- ✅ Weather model class created
- ✅ API service class implemented
- ✅ Weather widget with UI integration
- ✅ Error handling and loading states
- ✅ Demo data for reliable demonstration

## Technologies Used
- Flutter framework
- HTTP package for API calls
- OpenWeatherMap API
- Responsive design for mobile/web

---
**Note**: This portfolio demonstrates API integration skills as required for the midterm exam. The weather feature adds practical functionality while showcasing modern app development practices.