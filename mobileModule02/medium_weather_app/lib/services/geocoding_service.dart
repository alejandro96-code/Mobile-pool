import 'dart:convert';
import 'package:flutter/widgets.dart' show Locale;
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import '../models/city.dart';

/*
  GeocodingService gets a list of cities from a name using Open-Meteo
  If there are no matches the API does not send "results", so we
  return an empty list
  cityFromCoordinates does the opposite with the geocoding package, because
  Open-Meteo can not do it. If there is no name we show the coordinates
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

  static Future<City> cityFromCoordinates(double lat, double lon) async {
    Placemark? place;
    try {
      final places = await Geocoding(
        locale: const Locale('en'),
      ).placemarkFromCoordinates(lat, lon).timeout(const Duration(seconds: 5));
      if (places.isNotEmpty) place = places.first;
    } catch (_) {
      place = null;
    }

    final names = [place?.locality, place?.subAdministrativeArea];
    return City(
      name: names.firstWhere(
        (text) => text != null && text.isNotEmpty,
        orElse: () => '$lat, $lon',
      )!,
      region: place?.administrativeArea ?? '',
      country: place?.country ?? '',
      latitude: lat,
      longitude: lon,
    );
  }
}
