import 'dart:ui';
import 'package:flutter/material.dart';

class AnimatedCounter extends StatefulWidget {
  final int value;
  final Color color;

  const AnimatedCounter({required this.value, required this.color});

  @override
  _AnimatedCounterState createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter> {
  int displayValue = 0;

  @override
  void initState() {
    super.initState();
    animate();
  }

  @override
  void didUpdateWidget(covariant AnimatedCounter oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 🔥 SI CAMBIA EL VALOR → REANIMAR
    if (oldWidget.value != widget.value) {
      animate();
    }
  }

  void animate() async {
    displayValue = 0;

    for (int i = 0; i <= widget.value; i++) {
      await Future.delayed(const Duration(milliseconds: 20));

      if (!mounted) return;

      setState(() {
        displayValue = i;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      "$displayValue",
      style: const TextStyle(color: Colors.white, fontSize: 18),
    );
  }
}