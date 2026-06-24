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
          AppTheme.emerald500,
          AppTheme.emerald500,
          AppTheme.emerald500,
        ], // emerald to teal
        "bgGradient": const [
          Color.fromARGB(255, 202, 243, 224),
          Color.fromARGB(255, 202, 243, 224),
        ],
        "borderColor": const Color(0xCCF1F5F9), // slate-100
      },
      {
        "label": "Checked Out",
        "value": "1",
        "gradient": const [
          AppTheme.amber500,
          AppTheme.amber500,
          AppTheme.amber500,
        ], // amber to orangea
        "bgGradient": const [
          Color.fromARGB(255, 236, 226, 190),
          Color.fromARGB(255, 236, 226, 190),
        ],
        "borderColor": const Color(0xCCF1F5F9),
      },
      {
        "label": "Checked In",
        "value": "1",
        "gradient": const [
          AppTheme.blue500,
          AppTheme.blue500,
          AppTheme.blue500,
        ], // blue to cyan
        "bgGradient": const [
          Color.fromARGB(255, 189, 212, 243),
          Color.fromARGB(255, 189, 212, 243),
        ],
        "borderColor": const Color(0xCCF1F5F9),
      },
      {
        "label": "No Shows",
        "value": "1",
        "gradient": const [
          AppTheme.rose500,
          AppTheme.rose500,
          AppTheme.rose500,
        ], // rose to pink
        "bgGradient": const [
          Color.fromARGB(255, 235, 208, 210),
          Color.fromARGB(255, 235, 208, 210),
        ],
        "borderColor": const Color(0xCCF1F5F9),
      },
      {
        "label": "Follow-ups",
        "value": "2",
        "gradient": const [
          AppTheme.partnerTypeAssociates,
          AppTheme.partnerTypeAssociates,
          AppTheme.partnerTypeAssociates,
        ], // violet to fuchsia
        "bgGradient": const [
          Color.fromARGB(255, 213, 206, 250),
          Color.fromARGB(255, 213, 206, 250),
        ],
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
            style: TextStyle(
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
