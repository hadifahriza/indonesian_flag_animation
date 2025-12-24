import 'package:flutter/material.dart';

import 'flag_painter.dart';

void main() {
  runApp(const MaterialApp(home: IndonesianFlagAnimation(), debugShowCheckedModeBanner: false));
}

class IndonesianFlagAnimation extends StatefulWidget {
  const IndonesianFlagAnimation({super.key});

  @override
  State<IndonesianFlagAnimation> createState() => _IndonesianFlagAnimationState();
}

class _IndonesianFlagAnimationState extends State<IndonesianFlagAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background.jpg'),
          fit: BoxFit.fitHeight,
          alignment: Alignment.centerLeft,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 200),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(size: const Size(240, 165), painter: FlagPainter(_controller.value));
                },
              ),
              SizedBox(height: 50),
              Text(
                "DIRGAHAYU",
                style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
              Text(
                "REPUBLIK",
                style: TextStyle(color: Colors.red, fontSize: 30, fontWeight: FontWeight.w800),
                textAlign: TextAlign.center,
              ),
              Text(
                "INDONESIA",
                style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800),
                textAlign: TextAlign.center,
              ),
              Image.asset('assets/images/hut_ri_logo.png', height: 200),
              SizedBox(height: 50),
              Text(
                "by Hadi Fahriza",
                style: TextStyle(color: Colors.white, fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
