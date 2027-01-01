import 'package:material_ui/material_ui.dart';
import '../models/city.dart';
import '../models/weather.dart';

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

//CurrentView with the weather of now
class CurrentView extends StatelessWidget {
  const CurrentView({super.key, required this.city, required this.weather});

  final City city;
  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final HourWeather current = weather.current;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CityHeader(city: city),
            Text('${current.temperature} °C'),
            Text(current.description),
            Text('${current.windSpeed} km/h'),
          ],
        ),
      ),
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
