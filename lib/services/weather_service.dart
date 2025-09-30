import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  // Using OpenWeatherMap API (free tier)
  // You can get your own API key from: https://openweathermap.org/api
  static const String _apiKey = 'demo'; // Replace with your actual API key
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  // For demo purposes, we'll use a mock response if the API call fails
  static Future<Weather> getCurrentWeather(String cityName) async {
    try {
      final url = Uri.parse('$_baseUrl?q=$cityName&appid=$_apiKey');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data);
      } else {
        // Return demo data if API call fails (for portfolio demonstration)
        return _getDemoWeather(cityName);
      }
    } catch (e) {
      // Return demo data if there's any error (for portfolio demonstration)
      return _getDemoWeather(cityName);
    }
  }

  // Demo weather data for portfolio demonstration
  static Weather _getDemoWeather(String cityName) {
    return Weather(
      cityName: cityName.isNotEmpty ? cityName : 'Manila',
      temperature: 302.15, // 29°C in Kelvin
      description: 'partly cloudy',
      icon: '02d',
      feelsLike: 305.15, // 32°C in Kelvin
      humidity: 65,
      windSpeed: 3.5,
    );
  }

  // Get weather for current location (demo implementation)
  static Future<Weather> getCurrentLocationWeather() async {
    // For demo purposes, we'll return weather for Manila
    // In a real app, you'd use location services to get actual coordinates
    return getCurrentWeather('Manila');
  }

  // Get weather for multiple cities (for enhanced portfolio feature)
  static Future<List<Weather>> getMultipleCitiesWeather() async {
    final cities = ['Manila', 'Tokyo', 'New York', 'London'];
    final List<Weather> weatherList = [];

    for (String city in cities) {
      try {
        final weather = await getCurrentWeather(city);
        weatherList.add(weather);
      } catch (e) {
        // Skip cities that fail to load
        continue;
      }
    }

    return weatherList;
  }
}