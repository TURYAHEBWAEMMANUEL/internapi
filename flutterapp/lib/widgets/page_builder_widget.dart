import 'package:flutter/material.dart';
import '../constants.dart';

class PageBuilderWidget extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const PageBuilderWidget({
    Key? key,
    required this.title,
    required this.description,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Elegant Floating Icon Design
          Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              color: circleBg,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: primaryVibrant.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                )
              ],
            ),
            child: Icon(
              icon,
              size: 85,
              color: primaryVibrant,
            ),
          ),
          const SizedBox(height: 48),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: textDark,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: textMuted,
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}