// lib/screens/more_screen.dart
import 'package:flutter/material.dart';
import 'trig_screen.dart';
import 'converter_screen.dart';
import 'programmer_screen.dart';
import 'statistics_screen.dart';
import 'matrix_screen.dart';
import 'finance_screen.dart'; // NEW IMPORT
import 'networking_screen.dart'; // NEW IMPORT

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color cardColor = isDark ? const Color(0xFF2E2F38) : Colors.white;
    Color textColor = isDark ? Colors.white : Colors.black;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Advanced Tools',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4B5EFC),
          ),
        ),
        const SizedBox(height: 15),

        _buildMenuTile(
          context,
          title: 'Trigonometry',
          subtitle: 'sin, cos, tan and inverses',
          icon: Icons.change_history,
          iconColor: Colors.purpleAccent,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () => _navigateTo(context, 'Trigonometry', const TrigScreen()),
        ),
        const SizedBox(height: 15),

        _buildMenuTile(
          context,
          title: 'Unit Converter',
          subtitle: 'Length, Mass, Time, Data',
          icon: Icons.sync_alt,
          iconColor: Colors.greenAccent,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () =>
              _navigateTo(context, 'Unit Converter', const ConverterScreen()),
        ),
        const SizedBox(height: 15),

        _buildMenuTile(
          context,
          title: 'Programmer Mode',
          subtitle: 'HEX, DEC, OCT, BIN',
          icon: Icons.terminal,
          iconColor: Colors.orangeAccent,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () =>
              _navigateTo(context, 'Programmer Mode', const ProgrammerScreen()),
        ),
        const SizedBox(height: 15),

        _buildMenuTile(
          context,
          title: 'Statistics Engine',
          subtitle: 'Mean, Median, Mode, Variance',
          icon: Icons.bar_chart,
          iconColor: Colors.redAccent,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () => _navigateTo(
            context,
            'Statistics Engine',
            const StatisticsScreen(),
          ),
        ),
        const SizedBox(height: 15),

        _buildMenuTile(
          context,
          title: 'Matrix Calculator',
          subtitle: '2x2 Determinant & Inverse',
          icon: Icons.grid_3x3,
          iconColor: Colors.cyanAccent,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () =>
              _navigateTo(context, 'Matrix Calculator', const MatrixScreen()),
        ),
        const SizedBox(height: 15),

        // --- THE TWO NEW BUTTONS ---
        _buildMenuTile(
          context,
          title: 'Financial Suite',
          subtitle: 'EMI & GST/Tax Calculator',
          icon: Icons.attach_money,
          iconColor: Colors.amber,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () =>
              _navigateTo(context, 'Financial Suite', const FinanceScreen()),
        ),
        const SizedBox(height: 15),

        _buildMenuTile(
          context,
          title: 'IT & Networking',
          subtitle: 'IP Subnet Calculator',
          icon: Icons.router,
          iconColor: Colors.tealAccent,
          cardColor: cardColor,
          textColor: textColor,
          onTap: () =>
              _navigateTo(context, 'IT & Networking', const NetworkingScreen()),
        ),

        // ---------------------------
        const SizedBox(height: 40),
        const Text(
          'About Developer',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4B5EFC),
          ),
        ),
        const SizedBox(height: 15),
        _buildAboutCard(cardColor, textColor),
      ],
    );
  }

  void _navigateTo(BuildContext context, String title, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: screen,
        ),
      ),
    );
  }

  Widget _buildMenuTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color cardColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: cardColor == Colors.white
              ? [
                  const BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: textColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: textColor.withOpacity(0.3),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutCard(Color cardColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: cardColor == Colors.white
            ? [
                const BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(2, 2),
                ),
              ]
            : [],
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFF4B5EFC),
            child: Icon(Icons.person, size: 45, color: Colors.white),
          ),
          const SizedBox(height: 15),
          Text(
            'Utkarsh Pratap Singh',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'utkarshverma8756@gmail.com',
            style: TextStyle(color: textColor.withOpacity(0.6)),
          ),
          const SizedBox(height: 20),
          const Divider(height: 1),
          const SizedBox(height: 20),
          Text(
            'A 20-year-old B.Tech CSE student passionate about software engineering, computer networks, and building functional, beautiful interfaces.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: textColor.withOpacity(0.8),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
