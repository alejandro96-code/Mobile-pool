import 'package:material_ui/material_ui.dart';
import 'widgets/calc_button.dart';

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
      home: const MyHomePage(title: 'Calculator'),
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

/*
  _MyHomePageState with:
  one list of List<String> to use buttons
  two TextEditingController with operate Expresion and result
  _onButtonPressed with debugPrint
  1 widget with styles for operate Expresion and result saving in state for update
  1 widget with:
    styles for build and expanded for use all the remaining space
    SafeArea to automatic margin and padding withour notch
*/
class _MyHomePageState extends State<MyHomePage> {

  //
  static const List<List<String>> _buttons = [
    ['7', '8', '9', 'C', 'AC'],
    ['4', '5', '6', '+', '-'],
    ['1', '2', '3', '*', '/'],
    ['0', '.', '00', '='],
  ];

  final TextEditingController _expressionController =
      TextEditingController(text: '0');
  final TextEditingController _resultController =
      TextEditingController(text: '0');

  @override
  void dispose() {
    _expressionController.dispose();
    _resultController.dispose();
    super.dispose();
  }

  void _onButtonPressed(String label) {
    debugPrint('button pressed: $label');
  }

  Widget _display(TextEditingController controller, double fontSize) {
    return TextField(
      controller: controller,
      readOnly: true,
      textAlign: TextAlign.right,
      style: TextStyle(fontSize: fontSize, color: Colors.blueGrey),
      decoration: const InputDecoration(border: InputBorder.none),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _display(_expressionController, 40),
              _display(_resultController, 28),
              Expanded(
                child: Column(
                  children: [
                    for (final row in _buttons)
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final label in row)
                              CalcButton(
                                label: label,
                                onPressed: _onButtonPressed,
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
