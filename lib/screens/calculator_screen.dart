// lib/screens/calculator_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String userInput = '';
  String result = '0';

  final List<String> buttons = [
    'C',
    'DEL',
    '%',
    '/',
    '7',
    '8',
    '9',
    '*',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '00',
    '0',
    '.',
    '=',
  ];

  void onButtonPressed(String text) {
    HapticFeedback.lightImpact();

    setState(() {
      if (text == 'C') {
        userInput = '';
        result = '0';
      } else if (text == 'DEL') {
        if (userInput.isNotEmpty)
          userInput = userInput.substring(0, userInput.length - 1);
      } else if (text == '=') {
        calculateResult();
      } else {
        userInput += text;
      }
    });
  }

  void calculateResult() {
    try {
      String finalUserInput = userInput.replaceAll('%', '/100');
      Parser p = Parser();
      Expression exp = p.parse(finalUserInput);
      double eval = exp.evaluate(EvaluationType.REAL, ContextModel());

      setState(() {
        result = eval.toString();
        if (result.endsWith('.0'))
          result = result.substring(0, result.length - 2);
      });
    } catch (e) {
      setState(() {
        result = 'Error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    const Color(0xFF17171C),
                    const Color(0xFF2C2D35),
                    const Color(0xFF17171C),
                  ]
                : [
                    const Color(0xFFE0E5EC),
                    const Color(0xFFFFFFFF),
                    const Color(0xFFE0E5EC),
                  ],
          ),
        ),
        child: Column(
          children: [
            // Top Display Area
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                alignment: Alignment.bottomRight,
                child: SingleChildScrollView(
                  reverse: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        userInput,
                        style: TextStyle(
                          fontSize: 36,
                          color: isDark ? Colors.white54 : Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        result,
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Glassmorphic Keypad
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.black.withOpacity(0.02),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(40),
                  ),
                  border: Border(
                    top: BorderSide(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                ),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1.0,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    return AnimatedGlassButton(
                      text: buttons[index],
                      onTap: () => onButtonPressed(buttons[index]),
                      isDark: isDark,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Micro-Animated Glass Button
class AnimatedGlassButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final bool isDark;

  const AnimatedGlassButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.isDark,
  });

  @override
  State<AnimatedGlassButton> createState() => _AnimatedGlassButtonState();
}

class _AnimatedGlassButtonState extends State<AnimatedGlassButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.9,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. Default colors for standard number buttons
    Color textColor = widget.isDark ? Colors.white : Colors.black;
    Color bgColor = widget.isDark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.05);
    Color glowColor = Colors.transparent;

    // 2. High-Contrast overrides for special buttons
    if (widget.text == 'C' || widget.text == 'DEL' || widget.text == '%') {
      textColor = Colors.white; // Force white text
      bgColor = Colors.redAccent.withOpacity(0.7); // Red frosted background
    } else if (['=', '+', '-', '*', '/'].contains(widget.text)) {
      textColor = Colors.white; // Force white text
      bgColor = const Color(
        0xFF4B5EFC,
      ).withOpacity(0.8); // Blue frosted background
      glowColor = const Color(0xFF4B5EFC).withOpacity(0.4);
    }

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color: bgColor, // <--- Now using our dynamic background color
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: glowColor, blurRadius: 15, spreadRadius: 2),
                ],
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  widget.text,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
