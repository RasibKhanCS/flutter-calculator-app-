import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rasib\'s Calculator App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFA500),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          elevation: 8,
          shadowColor: Colors.black87,
        ),
        fontFamily: 'Roboto',
      ),
      home: const CalculatorApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String display = '0';
  String previousValue = '0';
  String operation = '';
  bool isScientific = false;
  double memory = 0;
  bool startNewNumber = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Rasib\'s Calculator',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        elevation: 8,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isScientific = !isScientific;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: isScientific
                        ? LinearGradient(
                            colors: [
                              Colors.orange[600]!,
                              Colors.orange[700]!,
                            ],
                          )
                        : null,
                    color: isScientific ? null : const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.orange[600]!,
                      width: 2,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    isScientific ? '🔬 Scientific' : '📱 Basic',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isScientific ? Colors.black87 : Colors.orange[400],
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0F0F0F),
              const Color(0xFF1A1A1A),
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    const Color(0xFF1A1A1A),
                    const Color(0xFF0D0D0D),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.orange[600]!.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.bottomRight,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      child: Text(
                        display,
                        style: const TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontSize: 64,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 2.0,
                          fontFamily: 'Roboto Mono',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (operation.isNotEmpty)
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        '$previousValue  $operation',
                        style: TextStyle(
                          color: Colors.orange[400],
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (!isScientific)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isScientific = true;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange[600]!,
                          Colors.orange[700]!,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange[600]!.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '🔬 Scientific Calculator',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                  child: isScientific
                      ? _buildScientificLayout()
                      : _buildBasicLayout(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicLayout() {
    return Column(
      children: [
        _buildButtonRow(['C', '±', '%', '÷']),
        _buildButtonRow(['7', '8', '9', '×']),
        _buildButtonRow(['4', '5', '6', '-']),
        _buildButtonRow(['1', '2', '3', '+']),
        _buildButtonRow(['0', '.', '=', '']),
      ],
    );
  }

  Widget _buildScientificLayout() {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              isScientific = false;
            });
          },
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.orange[600]!,
                width: 1.5,
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            margin: const EdgeInsets.only(bottom: 16),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '← Back to Basic',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFA500),
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildButtonRow(['C', '(', ')', '÷']),
        _buildButtonRow(['sin', 'cos', 'tan', '×']),
        _buildButtonRow(['√', 'x²', 'π', '-']),
        _buildButtonRow(['log', 'ln', '!', '+']),
        _buildButtonRow(['7', '8', '9', '=']),
        _buildButtonRow(['4', '5', '6', '%']),
        _buildButtonRow(['1', '2', '3', '±']),
        _buildButtonRow(['0', '.', 'M+', 'M-']),
        _buildButtonRow(['MR', 'MC', '^', '']),
      ],
    );
  }

  Widget _buildButtonRow(List<String> buttons) {
    return Row(
      children: buttons
          .map((btn) => Expanded(
                child: btn.isEmpty
                    ? const SizedBox()
                    : _buildButton(btn),
              ))
          .toList(),
    );
  }

  Widget _buildButton(String label) {
    Color buttonColor;
    Color textColor = Colors.white;
    bool isOperator = ['÷', '×', '-', '+', '=', '%', '^'].contains(label);

    if (isOperator) {
      buttonColor = Colors.orange[600]!;
      textColor = Colors.black87;
    } else if (['C', '±'].contains(label)) {
      buttonColor = const Color(0xFF2A2A2A);
      textColor = Colors.orange[300]!;
    } else if (['sin', 'cos', 'tan', '√', 'x²', 'π', 'log', 'ln', '!', 'M+', 'M-', 'MR', 'MC'].contains(label)) {
      buttonColor = const Color(0xFF2A2A2A);
      textColor = Colors.orange[300]!;
    } else {
      buttonColor = const Color(0xFF262626);
      textColor = Colors.white;
    }

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            if (isOperator)
              BoxShadow(
                color: Colors.orange[600]!.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              )
            else
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () => _handleButtonPress(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: textColor,
            padding: const EdgeInsets.symmetric(vertical: 26),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: isOperator
                    ? Colors.orange[600]!.withOpacity(0.2)
                    : Colors.grey[800]!,
                width: 1,
              ),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  void _handleButtonPress(String value) {
    setState(() {
      switch (value) {
        case 'C':
          _clear();
          break;
        case '=':
          _calculate();
          break;
        case '±':
          _toggleSign();
          break;
        case '%':
          _percentage();
          break;
        case '+':
        case '-':
        case '×':
        case '÷':
        case '^':
          _setOperation(value);
          break;
        case 'sin':
          _applyScientificFunction('sin');
          break;
        case 'cos':
          _applyScientificFunction('cos');
          break;
        case 'tan':
          _applyScientificFunction('tan');
          break;
        case '√':
          _applyScientificFunction('sqrt');
          break;
        case 'x²':
          _applyScientificFunction('square');
          break;
        case 'π':
          display = math.pi.toString();
          startNewNumber = true;
          break;
        case 'log':
          _applyScientificFunction('log');
          break;
        case 'ln':
          _applyScientificFunction('ln');
          break;
        case '!':
          _applyScientificFunction('factorial');
          break;
        case 'M+':
          memory += double.tryParse(display) ?? 0;
          break;
        case 'M-':
          memory -= double.tryParse(display) ?? 0;
          break;
        case 'MR':
          display = memory.toString();
          startNewNumber = true;
          break;
        case 'MC':
          memory = 0;
          break;
        case '(':
        case ')':
          display += value;
          break;
        default:
          _appendNumber(value);
      }
    });
  }

  void _appendNumber(String value) {
    if (startNewNumber) {
      display = value;
      startNewNumber = false;
    } else {
      if (display == '0' && value != '.') {
        display = value;
      } else if (value == '.' && display.contains('.')) {
        return;
      } else {
        display += value;
      }
    }
  }

  void _setOperation(String op) {
    if (operation.isEmpty) {
      previousValue = display;
      operation = op;
      startNewNumber = true;
    } else {
      _calculate();
      operation = op;
      previousValue = display;
      startNewNumber = true;
    }
  }

  void _calculate() {
    if (operation.isEmpty || startNewNumber) return;

    double prev = double.tryParse(previousValue) ?? 0;
    double curr = double.tryParse(display) ?? 0;
    double result = 0;

    switch (operation) {
      case '+':
        result = prev + curr;
        break;
      case '-':
        result = prev - curr;
        break;
      case '×':
        result = prev * curr;
        break;
      case '÷':
        result = curr != 0 ? prev / curr : 0;
        break;
      case '^':
        result = math.pow(prev, curr).toDouble();
        break;
    }

    display = result.toStringAsFixed(result.truncateToDouble() == result ? 0 : 10).replaceAll(RegExp(r'\.?0+$'), '');
    previousValue = '0';
    operation = '';
    startNewNumber = true;
  }

  void _percentage() {
    double current = double.tryParse(display) ?? 0;
    if (operation.isEmpty) {
      display = (current / 100).toString();
    } else {
      double prev = double.tryParse(previousValue) ?? 0;
      display = ((current / 100) * prev).toStringAsFixed(10).replaceAll(RegExp(r'\.?0+$'), '');
    }
    startNewNumber = true;
  }

  void _toggleSign() {
    double current = double.tryParse(display) ?? 0;
    display = (-current).toString();
    startNewNumber = true;
  }

  void _applyScientificFunction(String func) {
    double current = double.tryParse(display) ?? 0;
    double result = 0;

    switch (func) {
      case 'sin':
        result = math.sin(current * math.pi / 180);
        break;
      case 'cos':
        result = math.cos(current * math.pi / 180);
        break;
      case 'tan':
        result = math.tan(current * math.pi / 180);
        break;
      case 'sqrt':
        result = math.sqrt(current);
        break;
      case 'square':
        result = current * current;
        break;
      case 'log':
        result = math.log(current) / math.log(10);
        break;
      case 'ln':
        result = math.log(current);
        break;
      case 'factorial':
        result = _factorial(current.toInt()).toDouble();
        break;
    }

    display = result.toStringAsFixed(10).replaceAll(RegExp(r'\.?0+$'), '');
    startNewNumber = true;
  }

  int _factorial(int n) {
    if (n <= 1) return 1;
    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  void _clear() {
    display = '0';
    previousValue = '0';
    operation = '';
    startNewNumber = true;
  }
}
