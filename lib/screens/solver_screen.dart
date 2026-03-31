// lib/screens/solver_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';

class SolverScreen extends StatefulWidget {
  const SolverScreen({super.key});

  @override
  State<SolverScreen> createState() => _SolverScreenState();
}

class _SolverScreenState extends State<SolverScreen> {
  String _selectedMode = 'Quadratic';
  String _result = '';

  final TextEditingController _aCtrl = TextEditingController();
  final TextEditingController _bCtrl = TextEditingController();
  final TextEditingController _cCtrl = TextEditingController();
  final TextEditingController _a1Ctrl = TextEditingController();
  final TextEditingController _b1Ctrl = TextEditingController();
  final TextEditingController _c1Ctrl = TextEditingController();
  final TextEditingController _a2Ctrl = TextEditingController();
  final TextEditingController _b2Ctrl = TextEditingController();
  final TextEditingController _c2Ctrl = TextEditingController();

  void _solve() {
    setState(() {
      try {
        if (_selectedMode == 'Quadratic') {
          _solveQuadratic();
        } else {
          _solveLinear2Var();
        }
      } catch (e) {
        _result = 'Invalid input. Please enter numbers only.';
      }
    });
  }

  void _solveQuadratic() {
    double a = double.parse(_aCtrl.text);
    double b = double.parse(_bCtrl.text);
    double c = double.parse(_cCtrl.text);

    if (a == 0) {
      _result = "Not a quadratic equation (a cannot be 0)";
      return;
    }

    double discriminant = (b * b) - (4 * a * c);

    if (discriminant > 0) {
      double root1 = (-b + sqrt(discriminant)) / (2 * a);
      double root2 = (-b - sqrt(discriminant)) / (2 * a);
      _result =
          "Two Real Roots:\nx = ${root1.toStringAsFixed(2)}\nx = ${root2.toStringAsFixed(2)}";
    } else if (discriminant == 0) {
      double root = -b / (2 * a);
      _result = "One Real Root:\nx = ${root.toStringAsFixed(2)}";
    } else {
      double realPart = -b / (2 * a);
      double imaginaryPart = sqrt(-discriminant) / (2 * a);
      _result =
          "Complex Roots:\nx = ${realPart.toStringAsFixed(2)} + ${imaginaryPart.toStringAsFixed(2)}i\nx = ${realPart.toStringAsFixed(2)} - ${imaginaryPart.toStringAsFixed(2)}i";
    }
  }

  void _solveLinear2Var() {
    double a1 = double.parse(_a1Ctrl.text);
    double b1 = double.parse(_b1Ctrl.text);
    double c1 = double.parse(_c1Ctrl.text);
    double a2 = double.parse(_a2Ctrl.text);
    double b2 = double.parse(_b2Ctrl.text);
    double c2 = double.parse(_c2Ctrl.text);

    double determinant = (a1 * b2) - (a2 * b1);

    if (determinant == 0) {
      _result = "Lines are parallel or coincident.";
    } else {
      double x = ((c1 * b2) - (c2 * b1)) / determinant;
      double y = ((a1 * c2) - (a2 * c1)) / determinant;
      _result =
          "Solution:\nx = ${x.toStringAsFixed(2)}\ny = ${y.toStringAsFixed(2)}";
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    Color inputBg = isDark ? const Color(0xFF2E2F38) : Colors.white;
    Color textColor = isDark ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView(
        children: [
          // Mode Selector
          DropdownButtonFormField<String>(
            value: _selectedMode,
            decoration: InputDecoration(
              filled: true,
              fillColor: inputBg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
            dropdownColor: inputBg,
            style: TextStyle(color: textColor, fontSize: 16),
            items: ['Quadratic', 'Linear (2 Variables)']
                .map((mode) => DropdownMenuItem(value: mode, child: Text(mode)))
                .toList(),
            onChanged: (val) {
              setState(() {
                _selectedMode = val!;
                _result = '';
              });
            },
          ),
          const SizedBox(height: 30),

          // Dynamic Input Fields
          if (_selectedMode == 'Quadratic') ...[
            const Text(
              'ax² + bx + c = 0',
              style: TextStyle(fontSize: 20, color: Colors.blueAccent),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            _buildInputField('Value for a', _aCtrl, isDark),
            _buildInputField('Value for b', _bCtrl, isDark),
            _buildInputField('Value for c', _cCtrl, isDark),
          ] else ...[
            const Text(
              'a₁x + b₁y = c₁\na₂x + b₂y = c₂',
              style: TextStyle(fontSize: 18, color: Colors.blueAccent),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildInputField('a₁', _a1Ctrl, isDark)),
                const SizedBox(width: 10),
                Expanded(child: _buildInputField('b₁', _b1Ctrl, isDark)),
                const SizedBox(width: 10),
                Expanded(child: _buildInputField('c₁', _c1Ctrl, isDark)),
              ],
            ),
            Row(
              children: [
                Expanded(child: _buildInputField('a₂', _a2Ctrl, isDark)),
                const SizedBox(width: 10),
                Expanded(child: _buildInputField('b₂', _b2Ctrl, isDark)),
                const SizedBox(width: 10),
                Expanded(child: _buildInputField('c₂', _c2Ctrl, isDark)),
              ],
            ),
          ],

          const SizedBox(height: 30),

          // Solve Button
          ElevatedButton(
            onPressed: _solve,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: const Color(0xFF4B5EFC),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'SOLVE',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Result Display
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: inputBg,
              borderRadius: BorderRadius.circular(10),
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
            child: Text(
              _result.isEmpty ? 'Result will appear here' : _result,
              style: const TextStyle(fontSize: 20, color: Colors.greenAccent),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(
    String label,
    TextEditingController controller,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          signed: true,
          decimal: true,
        ),
        style: TextStyle(color: isDark ? Colors.white : Colors.black),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: isDark ? Colors.white54 : Colors.black54,
          ),
          filled: true,
          fillColor: isDark ? const Color(0xFF2E2F38) : Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
