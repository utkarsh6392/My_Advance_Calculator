// lib/screens/finance_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';

class FinanceScreen extends StatefulWidget {
  const FinanceScreen({super.key});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  String _mode = 'EMI Calculator';
  String _result = '0.0';

  final TextEditingController _pCtrl = TextEditingController(); // Principal
  final TextEditingController _rCtrl = TextEditingController(); // Rate
  final TextEditingController _tCtrl = TextEditingController(); // Tenure

  void _calculate() {
    setState(() {
      try {
        double p = double.parse(_pCtrl.text);
        double r = double.parse(_rCtrl.text);
        double t = double.parse(_tCtrl.text);

        if (_mode == 'EMI Calculator') {
          double monthlyRate = r / (12 * 100);
          double emi =
              (p * monthlyRate * pow(1 + monthlyRate, t)) /
              (pow(1 + monthlyRate, t) - 1);
          _result = "Monthly EMI: ₹${emi.toStringAsFixed(2)}";
        } else {
          double gstAmount = (p * r) / 100;
          _result =
              "Tax Amount: ₹${gstAmount.toStringAsFixed(2)}\nTotal: ₹${(p + gstAmount).toStringAsFixed(2)}";
        }
      } catch (e) {
        _result = 'Please enter valid numbers';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color cardColor = isDark ? const Color(0xFF2E2F38) : Colors.white;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView(
        children: [
          DropdownButtonFormField<String>(
            value: _mode,
            items: [
              'EMI Calculator',
              'GST/Tax',
            ].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
            onChanged: (val) => setState(() {
              _mode = val!;
              _result = '0.0';
            }),
          ),
          const SizedBox(height: 25),
          _buildField(
            _mode == 'EMI Calculator' ? 'Principal Amount' : 'Net Price',
            _pCtrl,
            isDark,
          ),
          _buildField(
            _mode == 'EMI Calculator' ? 'Annual Interest (%)' : 'Tax Rate (%)',
            _rCtrl,
            isDark,
          ),
          if (_mode == 'EMI Calculator')
            _buildField('Tenure (Months)', _tCtrl, isDark),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _calculate,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4B5EFC),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            child: const Text(
              'CALCULATE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              _result,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: ctrl,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
