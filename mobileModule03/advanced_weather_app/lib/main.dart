import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'components/top_bar.dart';
import 'components/bottom_bar.dart';
import 'components/suggestion_list.dart';
import 'components/weather_views.dart';
import 'models/city.dart';
import 'models/weather.dart';
import 'services/geocoding_service.dart';
import 'services/location_service.dart';
import 'services/weather_service.dart';

//main funtion
void main() {
  runApp(const MyApp());
}

//MyApp class with MyHomePage widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Mobile Piscine',
      theme: ThemeData(brightness: Brightness.dark),
      home: const MyHomePage(),
    );
  }
}

//MyHomePage class with state to start the aplication
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

/*
  State of MyHomePage with the search, the geolocation and the tabs
  _onSearchChanged waits 300 ms after the last key and asks for suggestions
  _onSearch is for the enter key, it uses the first city found
  _selectCity is for a city of the list, it closes the list and asks for
  the weather
  _loadWeather saves the city and the weather for the 3 tabs
  _onGeolocation asks the GPS for the coordinates and uses that city, or
  saves the message in _error if there is no permission
  _searchId and _locationId change with every new request, so if an old
  answer arrives late we can ignore it
  _tabContent shows the error, the loading or the view of the tab
*/
class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  static const String _connectionMessage =
      'The service connection is lost, please check your internet connection or try again later';

  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  City? _city;
  Weather? _weather;
  bool _loading = false;
  String? _error;
  List<City> _suggestions = [];
  Timer? _debounce;
  int _searchId = 0;
  int _locationId = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _onGeolocation();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _closeSuggestions() {
    _debounce?.cancel();
    _searchId++;
    setState(() => _suggestions = []);
  }

  void _onSearchChanged(String text) {
    _debounce?.cancel();
    final String name = text.trim();
    //the API needs 2 letters or more
    if (name.length < 2) {
      _closeSuggestions();
      return;
    }
    final int id = ++_searchId;
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      List<City> cities;
      try {
        cities = await GeocodingService.searchCities(name);
      } catch (_) {
        cities = [];
      }
      if (!mounted || id != _searchId) return;
      setState(() => _suggestions = cities);
    });
  }

  //new request for the 3 tabs, returns the id to know if it is the last one
  int _startLoading() {
    setState(() {
      _loading = true;
      _error = null;
    });
    return ++_locationId;
  }

  void _showError(String message) {
    setState(() {
      _city = null;
      _weather = null;
      _loading = false;
      _error = message;
    });
  }

  Future<void> _loadWeather(City city, int id) async {
    try {
      final weather = await WeatherService.getWeather(city);
      if (!mounted || id != _locationId) return;
      setState(() {
        _city = city;
        _weather = weather;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || id != _locationId) return;
      _showError(_connectionMessage);
    }
  }

  Future<void> _onSearch(String text) async {
    _closeSuggestions();
    final String name = text.trim();
    if (name.isEmpty) return;
    final int id = _startLoading();
    List<City> cities;
    try {
      cities = await GeocodingService.searchCities(name);
    } catch (_) {
      if (!mounted || id != _locationId) return;
      _showError(_connectionMessage);
      return;
    }
    if (!mounted || id != _locationId) return;
    if (cities.isEmpty) {
      _showError('Could not find any result for "$name"');
      return;
    }
    await _loadWeather(cities.first, id);
  }

  void _selectCity(City city) {
    FocusManager.instance.primaryFocus?.unfocus();
    _closeSuggestions();
    _searchController.text = city.name;
    _loadWeather(city, _startLoading());
  }

  Future<void> _onGeolocation() async {
    FocusManager.instance.primaryFocus?.unfocus();
    _searchController.clear();
    _closeSuggestions();
    final int id = _startLoading();
    try {
      final position = await LocationService.getCurrentPosition();
      final city = await GeocodingService.cityFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (!mounted || id != _locationId) return;
      await _loadWeather(city, id);
    } on LocationException catch (e) {
      if (!mounted || id != _locationId) return;
      _showError(e.message);
    }
  }

  Widget _tabContent(String name, Widget Function(City, Weather) view) {
    final String? error = _error;
    final City? city = _city;
    final Weather? weather = _weather;
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (error != null) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Text(
            error,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        ),
      );
    }
    if (city == null || weather == null) return Center(child: Text(name));
    return view(city, weather);
  }

  @override
  Widget build(BuildContext context) {
    //the background is outside the Scaffold, so it is fixed for the 3 tabs
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1B1D3A),
        image: DecorationImage(
          image: AssetImage('assets/background-weather-app.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: TopBar(
          searchController: _searchController,
          onChanged: _onSearchChanged,
          onSearch: _onSearch,
          onGeolocation: _onGeolocation,
        ),
        body: SafeArea(
          child: Stack(
            children: [
              TabBarView(
                controller: _tabController,
                children: [
                  _tabContent(
                    'Currently',
                    (city, weather) => CurrentView(city: city, weather: weather),
                  ),
                  _tabContent(
                    'Today',
                    (city, weather) => TodayView(city: city, weather: weather),
                  ),
                  _tabContent(
                    'Weekly',
                    (city, weather) => WeeklyView(city: city, weather: weather),
                  ),
                ],
              ),
              if (_suggestions.isNotEmpty)
                SuggestionList(cities: _suggestions, onSelected: _selectCity),
            ],
          ),
        ),
        bottomNavigationBar: BottomBar(controller: _tabController),
      ),
    );
  }
}
