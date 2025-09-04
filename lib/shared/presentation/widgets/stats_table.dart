import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

enum ChangeType { positive, negative, neutral }

class StatsTable extends StatelessWidget {
  final List<StatItem> stats;
  final EdgeInsetsGeometry? padding;

  const StatsTable({
    super.key,
    required this.stats,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              for (int i = 0; i < stats.length; i++) ...[
                Expanded(
                  child: _buildTableStatItem(
                    stats[i].title,
                    stats[i].value,
                    stats[i].color,
                  ),
                ),
                if (i < stats.length - 1)
                  Container(
                    width: 1,
                    height: 40,
                    color: Colors.white.withOpacity(0.1),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTableStatItem(String title, String value, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Value
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w800,
            fontSize: 32,
            letterSpacing: -0.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        // Title
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w500,
            fontSize: 12,
            letterSpacing: 0.3,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class StatItem {
  final String title;
  final String value;
  final Color color;

  const StatItem({
    required this.title,
    required this.value,
    required this.color,
  });
}
