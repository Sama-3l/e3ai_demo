import 'package:flutter/material.dart';

class BatteryIndicator
    extends
        StatelessWidget {
  final double charge; // 0.0 - 1.0

  const BatteryIndicator({
    super.key,
    required this.charge,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width: 200,
      height: 60,
      color: Colors.black, // background
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Black text (default)
          Text(
            "${(charge * 100).round()}%",
            style: const TextStyle(
              fontSize: 24,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),

          // White text clipped by charging fill
          ClipRect(
            child: Align(
              alignment: Alignment.centerLeft,
              widthFactor: charge, // shrink according to charge
              child: Text(
                "${(charge * 100).round()}%",
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
