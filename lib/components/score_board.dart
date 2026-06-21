import 'package:flutter/material.dart';

class ScoreBoard extends StatelessWidget {
  final int score;
  final int level;
  final bool isDark;

  const ScoreBoard({
    super.key,
    required this.score,
    required this.level,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle labelStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: isDark ? Colors.grey : Colors.grey,
    );
    final TextStyle valueStyle = TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: isDark ? Colors.white : Colors.black,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildInfoColumn('PONTUAÇÃO', score.toString(), labelStyle, valueStyle),
        _buildInfoColumn('NÍVEL', level.toString(), labelStyle, valueStyle),
      ],
    );
  }

  Widget _buildInfoColumn(
    String label,
    String value,
    TextStyle labelStyle,
    TextStyle valueStyle,
  ) {
    return Column(
      children: [
        Text(label, style: labelStyle),
        const SizedBox(height: 4),
        Text(value, style: valueStyle),
      ],
    );
  }
}
