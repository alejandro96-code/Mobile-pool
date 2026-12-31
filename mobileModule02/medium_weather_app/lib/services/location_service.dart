import 'package:geolocator/geolocator.dart';

/*
  LocationService gets the device position using the GPS
  Denied by default we see the message if we use denied or deniedForever
  getCurrentPosition for use the latitude and longitude
  Any other problem, like a GPS without signal, uses _failedMessage
*/
class LocationException implements Exception {
  const LocationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocationService {
  static const String _deniedMessage = 'Geolocation is not available, please enable it in your App settings';

  static const String _failedMessage = 'Geolocation is not available right now, please try again or search for a city';

  static Future<Position> getCurrentPosition() async {
    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw const LocationException(_deniedMessage);
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw const LocationException(_deniedMessage);
      }

      //the GPS can be without signal, so we only wait 15 seconds
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      ).timeout(const Duration(seconds: 5));
    } on LocationException {
      rethrow;
    } catch (_) {
      throw const LocationException(_failedMessage);
    }
  }
}
