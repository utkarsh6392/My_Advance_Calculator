// lib/screens/networking_screen.dart
import 'package:flutter/material.dart';

class NetworkingScreen extends StatefulWidget {
  const NetworkingScreen({super.key});

  @override
  State<NetworkingScreen> createState() => _NetworkingScreenState();
}

class _NetworkingScreenState extends State<NetworkingScreen> {
  final TextEditingController _ipCtrl = TextEditingController(
    text: "192.168.1.1",
  );
  final TextEditingController _cidrCtrl = TextEditingController(text: "24");
  String _output = "Enter IP and CIDR to calculate";

  void _calculateSubnet() {
    setState(() {
      try {
        int cidr = int.parse(_cidrCtrl.text);
        if (cidr < 0 || cidr > 32) throw Exception();

        // Calculate Mask
        int mask = (0xFFFFFFFF << (32 - cidr)) & 0xFFFFFFFF;
        String maskStr =
            "${(mask >> 24) & 0xFF}.${(mask >> 16) & 0xFF}.${(mask >> 8) & 0xFF}.${mask & 0xFF}";

        _output =
            "Subnet Mask: $maskStr\n"
            "Max Hosts: ${(1 << (32 - cidr)) - 2}";
      } catch (e) {
        _output = "Invalid CIDR (0-32)";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Text(
            "IP Subnet Calculator",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4B5EFC),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: _ipCtrl,
                  decoration: const InputDecoration(labelText: 'IP Address'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: TextField(
                  controller: _cidrCtrl,
                  decoration: const InputDecoration(labelText: '/CIDR'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _calculateSubnet,
              child: const Text("CALCULATE"),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            _output,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
