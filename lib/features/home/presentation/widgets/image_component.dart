import 'dart:ui';

import 'package:flutter/material.dart';

class ImageComponent extends StatelessWidget {
  const ImageComponent({super.key, required this.vehicle});

  final String vehicle;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Stack(
        children: [
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: 70,
                  sigmaY: 70,
                ), // 60 blur like Figma
                child: Container(
                  width: 200, // match vehicle width
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8), // 60% opacity
                    borderRadius: BorderRadius.circular(100), // oval
                  ),
                ),
              ),
            ),
          ),

          Image.asset(
            "assets/vehicles/$vehicle.png",
            width: 350,
            height: vehicle == "deux5" ? 300 : 350,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
