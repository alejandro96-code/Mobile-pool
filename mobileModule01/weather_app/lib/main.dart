import 'package:material_ui/material_ui.dart';
import 'components/top_bar.dart';
import 'components/bottom_bar.dart';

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
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Weather app'),
    );
  }
}

//MyHomePage widget with state to start the aplication
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _location = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String text) {
    setState(() => _location = text.trim());
  }

  void _onGeolocation() {
    FocusScope.of(context).unfocus();
    _searchController.clear();
    setState(() => _location = 'Geolocation');
  }

  Widget _tabContent(String name) {
    return Center(
      child: SingleChildScrollView(
        child: Text(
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
