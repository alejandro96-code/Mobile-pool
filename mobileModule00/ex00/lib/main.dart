import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Mobile Piscine',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Container(
              color: Colors.lightGreen,
              padding: const EdgeInsets.all(5),
              child: const Text('A simple text', style: TextStyle(color: Colors.black),),
            ),
            const SizedBox (height: 16),
            ElevatedButton(
              onPressed: () {
                debugPrint('Button pressed'); 
              },
              child: const Text('Click me', style: TextStyle(color: Colors.lightGreen),),
            ),
          ],
        ),
      ),
    );
  }
}
