import 'package:flutter/material.dart';

void main() {
  runApp(const MiTelefonoApp());
}

class MiTelefonoApp extends StatelessWidget {
  const MiTelefonoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Teléfono',
      theme: ThemeData.dark(),
      home: const PantallaCalculadora(),
    );
  }
}

class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({super.key});

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  String _input = '0';

  void _onButtonPressed(String text) {
    setState(() {
      if (text == 'C') {
        _input = '0';
      } else if (text == '=') {
        _input = "Resultado";
      } else {
        if (_input == '0') {
          _input = text;
        } else {
          _input += text;
        }
      }
    });
  }

  Widget _buildButton(String text, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(20),
            shape: const CircleBorder(),
          ),
          onPressed: () => _onButtonPressed(text),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📱 Mi Calculadora')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                _input,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  _buildButton('C', Colors.grey),
                  _buildButton('/', Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton('7', Colors.grey[800]!),
                  _buildButton('8', Colors.grey[800]!),
                  _buildButton('9', Colors.grey[800]!),
                  _buildButton('*', Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton('4', Colors.grey[800]!),
                  _buildButton('5', Colors.grey[800]!),
                  _buildButton('6', Colors.grey[800]!),
                  _buildButton('-', Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton('1', Colors.grey[800]!),
                  _buildButton('2', Colors.grey[800]!),
                  _buildButton('3', Colors.grey[800]!),
                  _buildButton('+', Colors.orange),
                ],
              ),
              Row(
                children: [
                  _buildButton('0', Colors.grey[800]!),
                  _buildButton('=', Colors.orange),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
