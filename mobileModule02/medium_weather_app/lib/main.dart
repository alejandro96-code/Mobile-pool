import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'components/top_bar.dart';
import 'components/bottom_bar.dart';
import 'components/suggestion_list.dart';
import 'models/city.dart';
import 'services/geocoding_service.dart';
import 'services/location_service.dart';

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
  _selectCity saves the city in _location and closes the suggestions
  _searchId and _locationId change with every new request, so if an old
  answer arrives late we can ignore it
  _onGeolocation funtion asks the GPS for the coordinates and saves them
  in _location, or saves the message in _error if there is no permission
  _tabContent widget for use _location text and print, or _error in red
  build widget with all builder using _tabContent widget
*/
class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _location = '';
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

  Future<void> _onSearch(String text) async {
    _closeSuggestions();
    final String name = text.trim();
    if (name.isEmpty) return;
    final int id = ++_locationId;
    try {
      final cities = await GeocodingService.searchCities(name);
      if (!mounted || id != _locationId) return;
      if (cities.isEmpty) {
        _showError('Could not find any result for "$name"');
      } else {
        _selectCity(cities.first);
      }
    } catch (_) {
      if (!mounted || id != _locationId) return;
      _showError('The service connection is lost, please try again later');
    }
  }

  void _selectCity(City city) {
    FocusManager.instance.primaryFocus?.unfocus();
    _closeSuggestions();
    _locationId++;
    _searchController.text = city.name;
    setState(() {
      _location =
          '${city.name}\n${city.details}\n${city.latitude} ${city.longitude}';
      _error = null;
    });
  }

  void _showError(String message) {
    setState(() {
      _location = '';
      _error = message;
    });
  }

  Future<void> _onGeolocation() async {
    FocusManager.instance.primaryFocus?.unfocus();
    _searchController.clear();
    _closeSuggestions();
    final int id = ++_locationId;
    try {
      final position = await LocationService.getCurrentPosition();
      if (!mounted || id != _locationId) return;
      setState(() {
        _location = '${position.latitude} ${position.longitude}';
        _error = null;
      });
    } on LocationException catch (e) {
      if (!mounted || id != _locationId) return;
      _showError(e.message);
    }
  }

  Widget _tabContent(String name) {
    final String? error = _error;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: error != null
            ? Text(
                error,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              )
            : Text(
                _location.isEmpty ? name : '$name\n$_location',
                textAlign: TextAlign.center,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                _tabContent('Currently'),
                _tabContent('Today'),
                _tabContent('Weekly'),
              ],
            ),
            if (_suggestions.isNotEmpty)
              SuggestionList(cities: _suggestions, onSelected: _selectCity),
          ],
        ),
      ),
      bottomNavigationBar: BottomBar(controller: _tabController),
    );
  }
}
