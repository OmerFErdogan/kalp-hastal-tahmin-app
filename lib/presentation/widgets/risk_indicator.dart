import 'package:flutter/material.dart';

class RiskIndicator extends StatelessWidget {
  final bool isHighRisk;
  final double diseaseProbability;

  const RiskIndicator({
    super.key,
    required this.isHighRisk,
    required this.diseaseProbability,
  });

  @override
  Widget build(BuildContext context) {
    final color = isHighRisk ? Colors.red : Colors.green;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Icon(
            isHighRisk ? Icons.warning_rounded : Icons.check_circle_rounded,
            size: 64,
            color: color,
          ),
          const SizedBox(height: 16),
          Text(
            isHighRisk ? 'Yuksek Risk' : 'Dusuk Risk',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Hastalik Olasiligi: %${diseaseProbability.toStringAsFixed(1)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
