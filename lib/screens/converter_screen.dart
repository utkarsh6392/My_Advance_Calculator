// lib/screens/converter_screen.dart
import 'package:flutter/material.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController _inputCtrl = TextEditingController();

  String _selectedCategory = 'Length';
  String _fromUnit = 'Meter';
  String _toUnit = 'Kilometer';
  String _result = '0.0';
  String _formulaText = '';

  // Data map for categories and their base multipliers
  final Map<String, Map<String, double>> _unitData = {
    'Length': {
      'Meter': 1.0,
      'Kilometer': 1000.0,
      'Centimeter': 0.01,
      'Millimeter': 0.001,
      'Mile': 1609.34,
      'Yard': 0.9144,
      'Foot': 0.3048,
      'Inch': 0.0254,
    },
    'Mass': {
      'Kilogram': 1.0,
      'Gram': 0.001,
      'Milligram': 0.000001,
      'Pound': 0.453592,
      'Ounce': 0.0283495,
    },
    'Time': {
      'Second': 1.0,
      'Millisecond': 0.001,
      'Minute': 60.0,
      'Hour': 3600.0,
      'Day': 86400.0,
    },
    'Digital Storage': {
      'Megabyte': 1.0,
      'Byte': 0.000001,
      'Kilobyte': 0.001,
      'Gigabyte': 1000.0,
      'Terabyte': 1000000.0,
    },
  };

  @override
  void initState() {
    super.initState();
    _updateFormulaText();
  }

  void _convert() {
    if (_inputCtrl.text.isEmpty) {
      setState(() {
        _result = '0.0';
        _updateFormulaText();
      });
      return;
    }

    try {
      double inputValue = double.parse(_inputCtrl.text);

      // Get the multipliers relative to the base unit
      double fromMultiplier = _unitData[_selectedCategory]![_fromUnit]!;
      double toMultiplier = _unitData[_selectedCategory]![_toUnit]!;

      // Conversion math: (Input * From) / To
      double calcResult = (inputValue * fromMultiplier) / toMultiplier;

      setState(() {
        // Remove trailing zeros for clean UI
        _result = calcResult.toStringAsFixed(
          calcResult.truncateToDouble() == calcResult ? 0 : 4,
        );
        _updateFormulaText();
      });
    } catch (e) {
      setState(() => _result = 'Error');
    }
  }

  void _updateFormulaText() {
    double fromMultiplier = _unitData[_selectedCategory]![_fromUnit]!;
    double toMultiplier = _unitData[_selectedCategory]![_toUnit]!;
    double ratio = fromMultiplier / toMultiplier;

    // Format ratio cleanly
    String ratioStr = ratio.toStringAsFixed(
      ratio.truncateToDouble() == ratio ? 0 : 6,
    );
    // Remove useless trailing zeros in decimals
    if (ratioStr.contains('.')) {
      ratioStr = ratioStr
          .replaceAll(RegExp(r'0*$'), '')
          .replaceAll(RegExp(r'\.$'), '');
    }

    _formulaText = '1 $_fromUnit = $ratioStr $_toUnit';
  }

  void _swapUnits() {
    setState(() {
      String temp = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = temp;
      _convert();
    });
  }

  void _onCategoryChanged(String? newCategory) {
    if (newCategory != null) {
      setState(() {
        _selectedCategory = newCategory;
        // Reset the default from/to units to the first two items in the new category
        List<String> keys = _unitData[_selectedCategory]!.keys.toList();
        _fromUnit = keys[0];
        _toUnit = keys[1];
        _inputCtrl.clear();
        _result = '0.0';
        _updateFormulaText();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color inputBg = isDark ? const Color(0xFF2E2F38) : Colors.white;
    Color textColor = isDark ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Category Selector
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: InputDecoration(
              filled: true,
              fillColor: inputBg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              prefixIcon: Icon(
                Icons.category,
                color: isDark ? Colors.white54 : Colors.black54,
              ),
            ),
            dropdownColor: inputBg,
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            items: _unitData.keys
                .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                .toList(),
            onChanged: _onCategoryChanged,
          ),

          const SizedBox(height: 30),

          // Input Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: inputBg,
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
                    decimal: true,
                  ),
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 32, color: textColor),
                  decoration: InputDecoration(
                    hintText: 'Enter value',
                    hintStyle: TextStyle(
                      color: isDark ? Colors.white24 : Colors.black26,
                    ),
                    border: InputBorder.none,
                  ),
                  onChanged: (val) =>
                      _convert(), // Auto-calculate as user types
                ),
                const Divider(),
                Text(
                  _result,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4B5EFC),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Display the Formula
          Center(
            child: Text(
              _formulaText,
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.greenAccent : Colors.green,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Unit Selectors & Swap Button
          Row(
            children: [
              Expanded(
                child: _buildUnitDropdown(
                  _fromUnit,
                  (val) {
                    setState(() {
                      _fromUnit = val!;
                      _convert();
                    });
                  },
                  inputBg,
                  textColor,
                ),
              ),

              IconButton(
                icon: const Icon(
                  Icons.swap_horiz,
                  size: 32,
                  color: Color(0xFF4B5EFC),
                ),
                onPressed: _swapUnits,
              ),

              Expanded(
                child: _buildUnitDropdown(
                  _toUnit,
                  (val) {
                    setState(() {
                      _toUnit = val!;
                      _convert();
                    });
                  },
                  inputBg,
                  textColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUnitDropdown(
    String currentValue,
    ValueChanged<String?> onChanged,
    Color bg,
    Color textC,
  ) {
    return DropdownButtonFormField<String>(
      isExpanded: true, // Prevents text overflow errors
      value: currentValue,
      decoration: InputDecoration(
        filled: true,
        fillColor: bg,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      dropdownColor: bg,
      style: TextStyle(color: textC, fontSize: 16),
      items: _unitData[_selectedCategory]!.keys
          .map((unit) => DropdownMenuItem(value: unit, child: Text(unit)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
