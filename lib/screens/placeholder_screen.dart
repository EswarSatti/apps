import 'package:flutter/material.dart';

class PlaceholderScreen extends StatelessWidget {
  final String section;
  final String screen;

  const PlaceholderScreen({
    super.key,
    required this.section,
    required this.screen,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B).withAlpha(128), // slate-800/50
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF334155)), // slate-700
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  section.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: Color(0xFF94A3B8), // slate-400
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  screen.substring(0, 1).toUpperCase() + screen.substring(1),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Content goes here',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B), // slate-500
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
