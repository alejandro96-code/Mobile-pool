/*
  Weather with the data of the 3 tabs from the Open-Meteo Forecast API
  the API sends one list for every field, so the position i of all the
  lists is the same hour or the same day
*/
class Weather {
  const Weather({
    required this.current,
    required this.hourly,
    required this.daily,
  });

  final HourWeather current;
  final List<HourWeather> hourly;
  final List<DayWeather> daily;

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final hourly = json['hourly'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;
    final hours = hourly['time'] as List<dynamic>;
    final days = daily['time'] as List<dynamic>;
    //the hourly list has 7 days, we only need the hours of the first one
    final String today = days.first as String;

    return Weather(
      current: HourWeather(
        time: current['time'] as String,
        temperature: (current['temperature_2m'] as num).toDouble(),
        description: weatherDescription(current['weather_code'] as int),
        windSpeed: (current['wind_speed_10m'] as num).toDouble(),
        code: current['weather_code'] as int,
        isDay: current['is_day'] == 1,
      ),
      hourly: [
        for (int i = 0; i < hours.length; i++)
          if ((hours[i] as String).startsWith(today))
            HourWeather(
              time: hours[i] as String,
              temperature: (hourly['temperature_2m'][i] as num).toDouble(),
              description: weatherDescription(hourly['weather_code'][i] as int),
              windSpeed: (hourly['wind_speed_10m'][i] as num).toDouble(),
              code: hourly['weather_code'][i] as int,
              isDay: hourly['is_day'][i] == 1,
            ),
      ],
      daily: [
        for (int i = 0; i < days.length; i++)
          DayWeather(
            date: days[i] as String,
            min: (daily['temperature_2m_min'][i] as num).toDouble(),
            max: (daily['temperature_2m_max'][i] as num).toDouble(),
            description: weatherDescription(daily['weather_code'][i] as int),
          ),
      ],
    );
  }
}

class HourWeather {
  const HourWeather({
    required this.time,
    required this.temperature,
    required this.description,
    required this.windSpeed,
    required this.code,
    required this.isDay,
  });

  //time comes like 2026-12-31T11:30
  final String time;
  final double temperature;
  final String description;
  final double windSpeed;
  //WMO code and day or night, we need them to choose the icon
  final int code;
  final bool isDay;

  String get hour => time.split('T').last;
}

class DayWeather {
  const DayWeather({
    required this.date,
    required this.min,
    required this.max,
    required this.description,
  });

  final String date;
  final double min;
  final double max;
  final String description;
}

/*
  the API sends the weather as a WMO code, here we change it to text
  WMO code is https://www.nodc.noaa.gov/archive/arc0021/0002199/1.1/data/0-data/HTML/WMO-CODE/WMO4677.HTM
  Meteo used WMO code https://open-meteo.com/en/docs
*/

String weatherDescription(int code) {
  return switch (code) {
    0 => 'Clear sky',
    1 => 'Mainly clear',
    2 => 'Partly cloudy',
    3 => 'Cloudy',
    45 || 48 => 'Fog',
    51 || 53 || 55 => 'Drizzle',
    56 || 57 => 'Freezing drizzle',
    61 => 'Light rain',
    63 => 'Rain',
    65 => 'Heavy rain',
    66 || 67 => 'Freezing rain',
    71 => 'Light snow',
    73 => 'Snow',
    75 => 'Heavy snow',
    77 => 'Snow grains',
    80 || 81 || 82 => 'Rain showers',
    85 || 86 => 'Snow showers',
    95 => 'Thunderstorm',
    97 => 'Heavy thunderstorm',
    96 || 99 => 'Thunderstorm with hail',
    _ => 'Unknown',
  };
}
