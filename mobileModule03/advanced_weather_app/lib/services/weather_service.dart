import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city.dart';
import '../models/weather.dart';

/*
  WeatherService gets the weather of a city using Open-Meteo
  timezone auto is for having the hours of the city, not of the phone
  by default the API uses Celsius and km/h
*/
class WeatherService {
  static Future<Weather> getWeather(City city) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '${city.latitude}',
      'longitude': '${city.longitude}',
      'current': 'temperature_2m,weather_code,wind_speed_10m,is_day',
      'hourly': 'temperature_2m,weather_code,wind_speed_10m,is_day',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'timezone': 'auto',
      'forecast_days': '7',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('HTTP error ${response.statusCode}');
    }
    return Weather.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}
