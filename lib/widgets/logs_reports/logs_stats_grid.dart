import 'package:acro_builder/theme/app_theme.dart';
import 'package:flutter/material.dart';

class LogsStatsGrid extends StatelessWidget {
  const LogsStatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      {
        "label": "Total Visits",
        "value": "3",
        "gradient": const [
          Color(0xFF10B981),
          Color(0xFF34D399),
          Color(0xFF2DD4BF),
        ], // emerald to teal
        "bgGradient": const [Color.fromARGB(255, 161, 219, 192), Color.fromARGB(128, 144, 184, 175)],
        "borderColor": const Color(0xCCF1F5F9), // slate-100
      },
      {
        "label": "Checked Out",
        "value": "1",
        "gradient": const [
          Color(0xFFF59E0B),
          Color(0xFFFB923C),
          Color(0xFFFBBF24),
        ], // amber to orange
        "bgGradient": const [Color.fromARGB(255, 196, 185, 142), Color.fromARGB(128, 194, 175, 152)],
        "borderColor": const Color(0xCCF1F5F9),
      },
      {
        "label": "Checked In",
        "value": "1",
        "gradient": const [
          Color(0xFF3B82F6),
          Color(0xFF38BDF8),
          Color(0xFF22D3EE),
        ], // blue to cyan
        "bgGradient": const [Color.fromARGB(255, 154, 177, 208), Color.fromARGB(128, 151, 177, 194)],
        "borderColor": const Color(0xCCF1F5F9),
      },
      {
        "label": "No Shows",
        "value": "1",
        "gradient": const [
          Color(0xFFF43F5E),
          Color(0xFFF87171),
          Color(0xFFF472B6),
        ], // rose to pink
        "bgGradient": const [Color.fromARGB(255, 196, 139, 143), Color.fromARGB(255, 196, 139, 143)],
        "borderColor": const Color(0xCCF1F5F9),
      },
      {
        "label": "Follow-ups",
        "value": "2",
        "gradient": const [
          Color(0xFF8B5CF6),
          Color(0xFFC084FC),
          Color(0xFFE879F9),
        ], // violet to fuchsia
        "bgGradient": const [Color.fromARGB(255, 165, 156, 211), Color.fromARGB(128, 197, 172, 222)],
        "borderColor": const Color(0xCCF1F5F9),
      },
    ];

    return Column(
      children: [
        // Top row - 3 stats
        Row(
          children: stats
              .take(3)
              .map(
                (stat) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: stat == stats[2] ? 0 : 8.0),
                    child: _buildStatItem(context, stat),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 8),
        // Bottom row - 2 stats (centered with padding)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Row(
            children: stats
                .skip(3)
                .map(
                  (stat) => Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: stat == stats.last ? 0 : 8.0,
                      ),
                      child: _buildStatItem(context, stat),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(BuildContext context, Map<String, dynamic> stat) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: stat["bgGradient"] as List<Color>,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: stat["borderColor"] as Color),
      ),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: stat["gradient"] as List<Color>,
            ).createShader(bounds),
            child: Text(
              stat["value"] as String,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.0,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            stat["label"] as String,
            textAlign: TextAlign.center,
            style:  TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimaryOf(context), // slate-500
            ),
          ),
        ],
      ),
    );
  }
}
