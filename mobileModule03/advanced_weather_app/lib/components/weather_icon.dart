import 'package:material_ui/material_ui.dart';

/*
  Icons of the weather_icons package
  we only use the font of the package, we can not import its Dart code because
  it extends IconData, and IconData is a final class in this Flutter version
  the codes are in https://erikflowers.github.io/weather-icons/
*/
class WeatherIcons {
  static const String _family = 'WeatherIcons';
  static const String _package = 'weather_icons';

  static const daySunny =
      IconData(0xf00d, fontFamily: _family, fontPackage: _package);
  static const nightClear =
      IconData(0xf02e, fontFamily: _family, fontPackage: _package);
  static const dayCloudy =
      IconData(0xf002, fontFamily: _family, fontPackage: _package);
  static const nightCloudy =
      IconData(0xf086, fontFamily: _family, fontPackage: _package);
  static const cloudy =
      IconData(0xf013, fontFamily: _family, fontPackage: _package);
  static const fog =
      IconData(0xf014, fontFamily: _family, fontPackage: _package);
  static const sprinkle =
      IconData(0xf01c, fontFamily: _family, fontPackage: _package);
  static const rain =
      IconData(0xf019, fontFamily: _family, fontPackage: _package);
  static const showers =
      IconData(0xf01a, fontFamily: _family, fontPackage: _package);
  static const sleet =
      IconData(0xf0b5, fontFamily: _family, fontPackage: _package);
  static const snow =
      IconData(0xf01b, fontFamily: _family, fontPackage: _package);
  static const thunderstorm =
      IconData(0xf01e, fontFamily: _family, fontPackage: _package);
  static const hail =
      IconData(0xf015, fontFamily: _family, fontPackage: _package);
  static const wind =
      IconData(0xf050, fontFamily: _family, fontPackage: _package);
  static const unknown =
      IconData(0xf07b, fontFamily: _family, fontPackage: _package);
}

//same WMO codes as weatherDescription, isDay changes the sun for the moon
IconData weatherIcon(int code, {required bool isDay}) {
  return switch (code) {
    0 || 1 => isDay ? WeatherIcons.daySunny : WeatherIcons.nightClear,
    2 => isDay ? WeatherIcons.dayCloudy : WeatherIcons.nightCloudy,
    3 => WeatherIcons.cloudy,
    45 || 48 => WeatherIcons.fog,
    51 || 53 || 55 => WeatherIcons.sprinkle,
    56 || 57 || 66 || 67 => WeatherIcons.sleet,
    61 || 63 || 65 => WeatherIcons.rain,
    71 || 73 || 75 || 77 || 85 || 86 => WeatherIcons.snow,
    80 || 81 || 82 => WeatherIcons.showers,
    95 || 97 => WeatherIcons.thunderstorm,
    96 || 99 => WeatherIcons.hail,
    _ => WeatherIcons.unknown,
  };
}
