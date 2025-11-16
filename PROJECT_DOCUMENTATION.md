# Personalized Weather Dashboard

A Flutter application that displays personalized weather information based on a student index number.

## Overview

This app reads a student index (e.g., 194174B), derives latitude/longitude coordinates from it, calls the Open-Meteo weather API, and displays current weather conditions. It includes offline caching capabilities to show the last successful result even when offline.

## Features

✅ **Student Index Input**: Enter your student index to derive unique coordinates
✅ **Coordinate Derivation**: Automatically calculates latitude/longitude from index
✅ **Real-time Weather Data**: Fetches current weather from Open-Meteo API
✅ **Weather Information Display**:
   - Temperature (°C)
   - Wind Speed (km/h)
   - Weather Code with description and emoji
   - Last updated timestamp
   - API request URL for verification

✅ **Offline Support**: Caches last successful weather data locally
✅ **Error Handling**: Friendly error messages with fallback to cached data
✅ **Loading Indicators**: Visual feedback during API calls
✅ **Beautiful UI**: Modern Material Design 3 with gradient backgrounds

## Coordinate Derivation Logic

```dart
firstTwo = int(index[0..1])  // e.g., 19 from "194174B"
nextTwo = int(index[2..3])   // e.g., 41 from "194174B"
lat = 5 + (firstTwo / 10.0)  // Range: 5.0 to 15.9
lon = 79 + (nextTwo / 10.0)  // Range: 79.0 to 89.9
```

### Example
For index `194174B`:
- Latitude: 5 + (19/10) = 6.90°
- Longitude: 79 + (41/10) = 83.10°

## Weather API

This app uses the **Open-Meteo API** (no API key required):
```
https://api.open-meteo.com/v1/forecast?latitude=LAT&longitude=LON&current_weather=true
```

The API returns:
- Current temperature
- Wind speed
- Weather code (WMO Weather interpretation codes)

## Technical Stack

- **Flutter**: Cross-platform UI framework
- **Dart**: Programming language
- **Dependencies**:
  - `http`: For REST API calls
  - `shared_preferences`: For local data caching
  - `intl`: For date/time formatting

## Project Structure

```
lib/
├── main.dart                          # Main app entry and UI
├── models/
│   └── weather_data.dart              # Weather data model
└── services/
    ├── coordinate_service.dart        # Coordinate derivation logic
    ├── weather_service.dart           # API integration
    └── cache_service.dart             # Local caching
```

## Installation & Running

1. **Prerequisites**:
   - Flutter SDK installed
   - Android Studio / Xcode (for emulators)
   - A physical device or emulator

2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the App**:
   ```bash
   flutter run
   ```

4. **Build for Android**:
   ```bash
   flutter build apk
   ```

## Usage Instructions

1. Launch the app
2. The student index field is pre-filled with `194174B` (you can change it)
3. View the derived latitude and longitude coordinates
4. Tap **"Fetch Weather"** to retrieve current weather data
5. View weather details including:
   - Weather condition with emoji
   - Current temperature
   - Wind speed
   - Weather code
   - Last update time
   - API request URL
6. If offline, the app displays cached data with a "(Cached)" indicator

## Error Handling

- **Network Errors**: Shows error message and attempts to load cached data
- **Invalid Index**: Validates that the first 4 characters are numeric
- **API Failures**: Displays friendly error messages
- **No Cache Available**: Informs user to fetch data at least once

## Caching Mechanism

The app uses `shared_preferences` to store the last successful weather fetch:
- Automatically saves after each successful API call
- Loads cached data on app startup
- Displays "(Cached)" badge when showing offline data
- Persists across app restarts

## Weather Code Interpretation

The app interprets WMO Weather codes and displays appropriate emojis:
- 0: Clear sky ☀️
- 1-3: Partly cloudy ⛅
- 45-48: Foggy 🌫️
- 51-55: Drizzle 🌦️
- 61-65: Rain 🌧️
- 71-77: Snow ❄️
- 80-82: Rain showers 🌧️
- 85-86: Snow showers 🌨️
- 95-99: Thunderstorm ⛈️

## UI Highlights

- **Gradient Background**: Smooth color transition
- **Card-based Layout**: Clean, organized information
- **Material Design 3**: Modern, accessible components
- **Responsive Design**: Works on various screen sizes
- **Dark Mode Support**: Automatically adapts to system theme
- **Loading States**: Visual feedback during operations
- **Selectable URL**: Easy to copy API request URL

## Requirements Checklist

- ✅ Text input for student index (pre-filled allowed)
- ✅ Show computed lat/lon (2 decimals)
- ✅ Button "Fetch Weather" → calls API
- ✅ Display temperature, wind speed, weather code
- ✅ Show last updated time
- ✅ Display exact request URL on screen
- ✅ Loading indicator while fetching
- ✅ Friendly error handling
- ✅ Cache last successful result with `shared_preferences`
- ✅ Show "(cached)" tag when offline

## Future Enhancements

- [ ] Add weather forecast (next 7 days)
- [ ] Multiple location support
- [ ] Weather graphs and charts
- [ ] Push notifications for weather alerts
- [ ] Location-based weather (GPS)
- [ ] Multiple theme options

## License

This project is created for educational purposes as part of the Wireless Communication and Mobile Networks course.

## Author

Student Index: 194174B

---

**Note**: If Open-Meteo is blocked on your network, you can modify the `WeatherService` class to use an alternative public weather API.
