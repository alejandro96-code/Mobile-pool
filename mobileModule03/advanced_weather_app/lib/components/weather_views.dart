import 'package:material_ui/material_ui.dart';
import '../models/city.dart';
import '../models/weather.dart';
import 'glass_box.dart';
import 'weather_icon.dart';

//CityHeader with the name, the region and the country, used in the 3 tabs
class CityHeader extends StatelessWidget {
  const CityHeader({super.key, required this.city});

  final City city;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        [
          city.name,
          city.region,
          city.country,
        ].where((text) => text.isNotEmpty).join('\n'),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/*
  CurrentView with the weather of now in a card
  the card is dark and a bit transparent, so the text is easy to read over
  the snow of the background
  first the city, then the temperature next to the icon, and the wind below
*/
class CurrentView extends StatelessWidget {
  const CurrentView({super.key, required this.city, required this.weather});

  static const Color _accent = Color(0xFFFFC89A);

  final City city;
  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final HourWeather current = weather.current;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: GlassBox(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _location(),
                  const SizedBox(height: 24),
                  _temperature(current),
                  const Divider(height: 40, color: Colors.white24),
                  _wind(current),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _location() {
    return Row(
      children: [
        const Icon(Icons.location_on, color: _accent, size: 28),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (city.details.isNotEmpty)
                Text(
                  city.details,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _temperature(HourWeather current) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //FittedBox makes the number smaller if the screen is small
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${current.temperature}°C',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 56,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              Text(
                current.description,
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        //these icons are wider than their size, so they need a bigger box
        SizedBox(
          width: 110,
          child: Center(
            child: Icon(
              weatherIcon(current.code, isDay: current.isDay),
              color: _accent,
              size: 76,
            ),
          ),
        ),
      ],
    );
  }

  Widget _wind(HourWeather current) {
    return Row(
      children: [
        const Icon(WeatherIcons.wind, color: _accent, size: 24),
        const SizedBox(width: 16),
        const Expanded(
          child: Text(
            'Wind',
            style: TextStyle(color: Colors.white70, fontSize: 18),
          ),
        ),
        Text(
          '${current.windSpeed} km/h',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

//TodayView with one row for every hour of the day
class TodayView extends StatelessWidget {
  const TodayView({super.key, required this.city, required this.weather});

  final City city;
  final Weather weather;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CityHeader(city: city),
        for (final hour in weather.hourly)
          _WeatherRow([
            hour.hour,
            '${hour.temperature} °C',
            hour.description,
            '${hour.windSpeed} km/h',
          ]),
      ],
    );
  }
}

//WeeklyView with one row for every day of the week
class WeeklyView extends StatelessWidget {
  const WeeklyView({super.key, required this.city, required this.weather});

  final City city;
  final Weather weather;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CityHeader(city: city),
        for (final day in weather.daily)
          _WeatherRow([
            day.date,
            'min ${day.min} °C',
            'max ${day.max} °C',
            day.description,
          ]),
      ],
    );
  }
}

//_WeatherRow puts the texts in columns with the same width
class _WeatherRow extends StatelessWidget {
  const _WeatherRow(this.texts);

  final List<String> texts;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          for (final text in texts)
            Expanded(child: Text(text, textAlign: TextAlign.center)),
        ],
      ),
    );
  }
}
