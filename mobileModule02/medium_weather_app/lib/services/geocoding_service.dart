import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city.dart';

/*
  GeocodingService gets a list of cities from a name using Open-Meteo
  If there are no matches the API does not send "results", so we
  return an empty list
*/
class GeocodingService {
  static Future<List<City>> searchCities(String name) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': name,
      'count': '3',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('HTTP error ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>? ?? [];
    return results
        .map((item) => City.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
