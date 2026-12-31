/*
  City with the data we need from the Open-Meteo Geocoding API
  region and country can be missing in the API, then we use an empty String
*/
class City {
  const City({
    required this.name,
    required this.region,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final String region;
  final String country;
  final double latitude;
  final double longitude;

  //region and country in one line, without the empty ones
  String get details =>
      [region, country].where((text) => text.isNotEmpty).join(', ');

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      name: json['name'] as String,
      region: json['admin1'] as String? ?? '',
      country: json['country'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
