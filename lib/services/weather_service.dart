import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  // Static Constants
  static const String apiKey = '07c87bd40877d74f5f401b1d6c8fffa2'; // Replace with your actual key
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling.');
      }
      else {
        // Fixed the interpolation syntax here
        throw Exception('Failed to load weather. Status: ${response.statusCode}');
      }
    } catch (e) {
      // Re-throwing the error or a custom message
      throw Exception('Failed to load weather: $e');
    }
  }
}