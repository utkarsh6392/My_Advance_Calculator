// lib/screens/matrix_screen.dart
import 'package:flutter/material.dart';

class MatrixScreen extends StatefulWidget {
  const MatrixScreen({super.key});

  @override
  State<MatrixScreen> createState() => _MatrixScreenState();
}

class _MatrixScreenState extends State<MatrixScreen> {
  // Controllers for a 2x2 Matrix: [a, b] / [c, d]
  final TextEditingController _aCtrl = TextEditingController(text: '0');
  final TextEditingController _bCtrl = TextEditingController(text: '0');
  final TextEditingController _cCtrl = TextEditingController(text: '0');
  final TextEditingController _dCtrl = TextEditingController(text: '0');

  String _determinant = '-';
  String _inverse = '-';

  void _calculateMatrix() {
    setState(() {
      try {
        double a = double.parse(_aCtrl.text);
        double b = double.parse(_bCtrl.text);
        double c = double.parse(_cCtrl.text);
        double d = double.parse(_dCtrl.text);

        // Calculate Determinant: (ad - bc)
        double det = (a * d) - (b * c);
        _determinant = det.toStringAsFixed(2);

        // Calculate Inverse
        if (det == 0) {
          _inverse = 'No Inverse (Det = 0)';
        } else {
          double invA = d / det;
          double invB = -b / det;
          double invC = -c / det;
          double invD = a / det;

          _inverse =
              '[ ${invA.toStringAsFixed(2)} , ${invB.toStringAsFixed(2)} ]\n'
              '[ ${invC.toStringAsFixed(2)} , ${invD.toStringAsFixed(2)} ]';
        }
      } catch (e) {
        _determinant = 'Error';
        _inverse = 'Error';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color cardColor = isDark ? const Color(0xFF2E2F38) : Colors.white;
    Color textColor = isDark ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView(
        children: [
          const Text(
            '2x2 Matrix Operations',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 20),

          // Matrix Input Grid
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _matrixInput(_aCtrl, isDark),
                    _matrixInput(_bCtrl, isDark),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _matrixInput(_cCtrl, isDark),
                    _matrixInput(_dCtrl, isDark),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _calculateMatrix,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4B5EFC),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            child: const Text(
              'CALCULATE',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 30),
          _buildResultCard('Determinant', _determinant, cardColor, textColor),
          const SizedBox(height: 15),
          _buildResultCard('Inverse Matrix', _inverse, cardColor, textColor),
        ],
      ),
    );
  }

  Widget _matrixInput(TextEditingController ctrl, bool isDark) {
    return SizedBox(
      width: 80,
      child: TextField(
        controller: ctrl,
        keyboardType: const TextInputType.numberWithOptions(
          signed: true,
          decimal: true,
        ),
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20,
          color: isDark ? Colors.white : Colors.black,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: isDark ? Colors.grey[800] : Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, String value, Color bg, Color textC) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, color: textC.withOpacity(0.6)),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textC,
            ),
          ),
        ],
      ),
    );
  }
}
