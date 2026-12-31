import 'package:material_ui/material_ui.dart';
import 'components/top_bar.dart';
import 'components/bottom_bar.dart';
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
  State of MyHomePage with init states and 2 funtions asn 2 widget
  _onSearch funtion for use your text in _location String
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

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _onGeolocation();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String text) {
    setState(() {
      _location = text.trim();
      _error = null;
    });
  }

  Future<void> _onGeolocation() async {
    FocusManager.instance.primaryFocus?.unfocus();
    _searchController.clear();
    try {
      final position = await LocationService.getCurrentPosition();
      if (!mounted) return;
      setState(() {
        _location = '${position.latitude} ${position.longitude}';
        _error = null;
      });
    } on LocationException catch (e) {
      if (!mounted) return;
      setState(() {
        _location = '';
        _error = e.message;
      });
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
        onSearch: _onSearch,
        onGeolocation: _onGeolocation,
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            _tabContent('Currently'),
            _tabContent('Today'),
            _tabContent('Weekly'),
          ],
        ),
      ),
      bottomNavigationBar: BottomBar(controller: _tabController),
    );
  }
}
