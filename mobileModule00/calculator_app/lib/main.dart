import 'package:material_ui/material_ui.dart';

import 'widgets/calc_button.dart';
import 'calculator.dart';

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
      home: const MyHomePage(title: 'Calculator'),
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
  // El teclado descrito como datos: cada lista interna es una fila.
  static const List<List<String>> _buttons = [
    ['7', '8', '9', 'C', 'AC'],
    ['4', '5', '6', '+', '-'],
    ['1', '2', '3', '*', '/'],
    ['0', '.', '00', '='],
  ];

  // Controllers de los TextField. Se guardan en el State para poder
  final TextEditingController _expressionController =
      TextEditingController(text: '0');
  final TextEditingController _resultController =
      TextEditingController(text: '0');

  final ScrollController _expressionScroll = ScrollController();

  @override
  void dispose() {
    _expressionScroll.dispose();
    _expressionController.dispose();
    _resultController.dispose();
    super.dispose();
  }

  void _onButtonPressed(String label) {
    debugPrint('button pressed: $label');
    final current = _expressionController.text;

    switch (label) {
      case 'AC':
        _expressionController.text = '0';
        _resultController.text = '0';
      case 'C':
        _expressionController.text = deleteLast(current);
      case '=':
        _resultController.text = calculate(current);
      default:
        _expressionController.text = append(current, label);
    }
    _scrollToEnd();
  }

  // Muestra el final de la expresión cuando no cabe entera.
  // Espera a que se dibuje el texto nuevo para conocer su ancho.
  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_expressionScroll.hasClients) return;
      _expressionScroll.jumpTo(_expressionScroll.position.maxScrollExtent);
    });
  }

  Widget _display(
    TextEditingController controller,
    double fontSize, {
    ScrollController? scrollController,
  }) {
    return TextField(
      controller: controller,
      scrollController: scrollController,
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
      // SafeArea evita el notch y las barras del sistema.
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _display(
                _expressionController,
                40,
                scrollController: _expressionScroll,
              ),
              _display(_resultController, 28),
              const Divider(),
              // El teclado ocupa todo el espacio que queda.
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
                                color: Colors.blueGrey,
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
