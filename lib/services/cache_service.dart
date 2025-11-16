import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_data.dart';

class CacheService {
  static const String _cacheKey = 'weather_data_cache';

  Future<void> saveWeatherData(WeatherData data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = json.encode(data.toJson());
      await prefs.setString(_cacheKey, jsonString);
    } catch (e) {
      print('Error saving cache: $e');
    }
  }

  Future<WeatherData?> getCachedWeatherData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_cacheKey);
      
      if (jsonString != null) {
        final jsonData = json.decode(jsonString);
        return WeatherData.fromJson(jsonData).copyWith(isCached: true);
      }
      return null;
    } catch (e) {
      print('Error reading cache: $e');
      return null;
    }
  }

  Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cacheKey);
    } catch (e) {
      print('Error clearing cache: $e');
    }
  }
}
