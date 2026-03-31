// lib/screens/trig_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';

class TrigScreen extends StatefulWidget {
  const TrigScreen({super.key});

  @override
  State<TrigScreen> createState() => _TrigScreenState();
}

class _TrigScreenState extends State<TrigScreen> {
  final TextEditingController _inputCtrl = TextEditingController();
  String _result = '0.0';
  bool _isDegree = true;

  void _calculateTrig(String operation) {
    setState(() {
      try {
        if (_inputCtrl.text.isEmpty) {
          _result = 'Enter a value';
          return;
        }

        double inputValue = double.parse(_inputCtrl.text);
        double calcValue = inputValue;

        if (_isDegree && ['sin', 'cos', 'tan'].contains(operation)) {
          calcValue = inputValue * (pi / 180.0);
        }

        double answer = 0.0;
        switch (operation) {
          case 'sin':
            answer = sin(calcValue);
            break;
          case 'cos':
            answer = cos(calcValue);
            break;
          case 'tan':
            answer = tan(calcValue);
            break;
          case 'asin':
            answer = asin(calcValue);
            break;
          case 'acos':
            answer = acos(calcValue);
            break;
          case 'atan':
            answer = atan(calcValue);
            break;
        }

        if (_isDegree && ['asin', 'acos', 'atan'].contains(operation)) {
          answer = answer * (180.0 / pi);
        }

        _result = answer.toStringAsFixed(4);
      } catch (e) {
        _result = 'Invalid Input';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check the current theme
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    // Define dynamic colors
    Color containerBg = isDark ? const Color(0xFF2E2F38) : Colors.white;
    Color textColor = isDark ? Colors.white : Colors.black;
    Color hintColor = isDark ? Colors.white24 : Colors.black26;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Display Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: containerBg,
              borderRadius: BorderRadius.circular(20),
              boxShadow: isDark
                  ? []
                  : [
                      const BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextField(
                  controller: _inputCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                    decimal: true,
                  ),
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 32, color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Enter angle/value',
                    hintStyle: TextStyle(color: hintColor),
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _result,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.greenAccent,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Degree / Radian Toggle
          Center(
            child: ToggleButtons(
              isSelected: [_isDegree, !_isDegree],
              onPressed: (index) {
                setState(() {
                  _isDegree = index == 0;
                });
              },
              fillColor: Colors.blueAccent.withOpacity(0.2),
              selectedColor: Colors.blueAccent,
              color: isDark ? Colors.white54 : Colors.black54,
              borderRadius: BorderRadius.circular(15),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    'DEG',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    'RAD',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Function Buttons Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 2.5,
              children: [
                _buildTrigButton('sin', isDark),
                _buildTrigButton('asin', isDark),
                _buildTrigButton('cos', isDark),
                _buildTrigButton('acos', isDark),
                _buildTrigButton('tan', isDark),
                _buildTrigButton('atan', isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrigButton(String label, bool isDark) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isDark
            ? const Color(0xFF4E505F)
            : const Color(0xFFD2D3DA),
        foregroundColor: isDark ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: isDark ? 0 : 2, // Add slight shadow in light mode
      ),
      onPressed: () => _calculateTrig(label),
      child: Text(
        label,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
