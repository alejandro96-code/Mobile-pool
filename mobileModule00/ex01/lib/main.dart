import 'package:material_ui/material_ui.dart';

//main funtion
void main() {
  runApp(const MyApp());
}

//MyApp fuction with MyHomePage widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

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

//MyHomePage widget with state to start the aplication
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

//_MyHomePageState content
class _MyHomePageState extends State<MyHomePage> {

  String _text = 'A simple text';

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
              child: Text(_text, style: TextStyle(color: Colors.black),),
            ),
            const SizedBox (height: 16),
            ElevatedButton(
              onPressed: () {
                debugPrint('Button pressed'); 
                setState(() {
                  _text = (_text == 'A simple text') ? 'Hello World!' : 'A simple text';
                });
              },
              child: const Text('Click me', style: TextStyle(color: Colors.lightGreen),),
            ),
          ],
        ),
      ),
    );
  }
}
