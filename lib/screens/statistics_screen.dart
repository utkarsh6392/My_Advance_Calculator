// lib/screens/statistics_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final TextEditingController _inputCtrl = TextEditingController();

  String _mean = '0',
      _median = '0',
      _mode = '0',
      _variance = '0',
      _stdDev = '0';

  void _calculateStats() {
    setState(() {
      try {
        if (_inputCtrl.text.isEmpty) return;

        // Parse comma-separated string to a List of doubles
        List<double> data = _inputCtrl.text
            .split(',')
            .map((e) => double.parse(e.trim()))
            .toList();

        if (data.isEmpty) return;

        // 1. Mean
        double sum = data.reduce((a, b) => a + b);
        double mean = sum / data.length;
        _mean = mean.toStringAsFixed(4);

        // 2. Median
        data.sort();
        double median;
        if (data.length % 2 == 0) {
          median = (data[data.length ~/ 2 - 1] + data[data.length ~/ 2]) / 2;
        } else {
          median = data[data.length ~/ 2];
        }
        _median = median.toStringAsFixed(4);

        // 3. Mode (Most frequent element)
        Map<double, int> frequency = {};
        for (var num in data) {
          frequency[num] = (frequency[num] ?? 0) + 1;
        }
        double mode = frequency.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;
        _mode = mode.toStringAsFixed(4);

        // 4. Variance & Standard Deviation
        double sqDiffSum = data
            .map((num) => pow(num - mean, 2))
            .reduce((a, b) => a + b)
            .toDouble();
        double variance = sqDiffSum / data.length;
        _variance = variance.toStringAsFixed(4);
        _stdDev = sqrt(variance).toStringAsFixed(4);
      } catch (e) {
        _mean = 'Err';
        _median = 'Err';
        _mode = 'Err';
        _variance = 'Err';
        _stdDev = 'Err';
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
            keyboardType: TextInputType.text,
            style: TextStyle(color: textColor),
            decoration: InputDecoration(
              labelText: 'Enter Data (e.g. 10, 20, 30)',
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4B5EFC),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              onPressed: _calculateStats,
              child: const Text(
                'CALCULATE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.5,
              children: [
                _buildStatCard('Mean (Average)', _mean, cardColor, textColor),
                _buildStatCard('Median', _median, cardColor, textColor),
                _buildStatCard('Mode', _mode, cardColor, textColor),
                _buildStatCard('Variance', _variance, cardColor, textColor),
                _buildStatCard('Standard Dev', _stdDev, cardColor, textColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color bg, Color textC) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14, color: textC.withOpacity(0.6)),
          ),
          const SizedBox(height: 10),
          FittedBox(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textC,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
