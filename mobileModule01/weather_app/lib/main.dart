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

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(controller: _tabController),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: const [
            Center(child: Text('Currently')),
            Center(child: Text('Today')),
            Center(child: Text('Weekly')),
          ],
        ),
      ),
      bottomNavigationBar: BottomBar(controller: _tabController),
    );
  }
}
