// lib/screens/programmer_screen.dart
import 'package:flutter/material.dart';

class ProgrammerScreen extends StatefulWidget {
  const ProgrammerScreen({super.key});

  @override
  State<ProgrammerScreen> createState() => _ProgrammerScreenState();
}

class _ProgrammerScreenState extends State<ProgrammerScreen> {
  final TextEditingController _inputCtrl = TextEditingController();

  String _hex = '0';
  String _dec = '0';
  String _oct = '0';
  String _bin = '0';

  void _convert(String value) {
    setState(() {
      if (value.isEmpty) {
        _hex = '0';
        _dec = '0';
        _oct = '0';
        _bin = '0';
        return;
      }
      try {
        // Parse input as an integer
        int number = int.parse(value);
        _dec = number.toString();
        _hex = number.toRadixString(16).toUpperCase();
        _oct = number.toRadixString(8);
        _bin = number.toRadixString(2);
      } catch (e) {
        _hex = 'Err';
        _dec = 'Err';
        _oct = 'Err';
        _bin = 'Err';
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
      child: Column(
        children: [
          TextField(
            controller: _inputCtrl,
            keyboardType: TextInputType.number,
            style: TextStyle(fontSize: 24, color: textColor),
            decoration: InputDecoration(
              labelText: 'Enter Decimal Value',
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              prefixIcon: const Icon(Icons.numbers),
            ),
            onChanged: _convert,
          ),
          const SizedBox(height: 30),
          Expanded(
            child: ListView(
              children: [
                _buildBaseCard(
                  'HEX',
                  _hex,
                  Colors.orangeAccent,
                  cardColor,
                  textColor,
                ),
                const SizedBox(height: 15),
                _buildBaseCard(
                  'DEC',
                  _dec,
                  Colors.blueAccent,
                  cardColor,
                  textColor,
                ),
                const SizedBox(height: 15),
                _buildBaseCard(
                  'OCT',
                  _oct,
                  Colors.greenAccent,
                  cardColor,
                  textColor,
                ),
                const SizedBox(height: 15),
                _buildBaseCard(
                  'BIN',
                  _bin,
                  Colors.purpleAccent,
                  cardColor,
                  textColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBaseCard(
    String label,
    String value,
    Color accent,
    Color bg,
    Color textC,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: accent,
            ),
          ),
          Flexible(
            child: SelectableText(
              value,
              style: TextStyle(
                fontSize: 22,
                color: textC,
                letterSpacing: label == 'BIN' ? 2 : 1,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
