import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_data.dart';

class WeatherService {
  static const String baseUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<WeatherData> fetchWeather(double latitude, double longitude) async {
    final url = '$baseUrl?latitude=${latitude.toStringAsFixed(2)}&longitude=${longitude.toStringAsFixed(2)}&current_weather=true';
    
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final currentWeather = data['current_weather'];

        return WeatherData(
          temperature: currentWeather['temperature']?.toDouble() ?? 0.0,
          windSpeed: currentWeather['windspeed']?.toDouble() ?? 0.0,
          weatherCode: currentWeather['weathercode'] ?? 0,
          lastUpdated: DateTime.now(),
          isCached: false,
          latitude: latitude,
          longitude: longitude,
          requestUrl: url,
        );
      } else {
        throw Exception('Failed to fetch weather data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
