import 'package:flutter/material.dart';

import '../../domain/entities/prediction_result.dart';
import '../widgets/recommendation_list.dart';
import '../widgets/risk_indicator.dart';

class ResultScreen extends StatelessWidget {
  final PredictionResult result;

  const ResultScreen({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tahmin Sonucu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RiskIndicator(
              isHighRisk: result.isHighRisk,
              diseaseProbability: result.diseaseProbability,
            ),
            const SizedBox(height: 24),
            _buildProbabilityCard(context),
            const SizedBox(height: 16),
            _buildMessageCard(context),
            const SizedBox(height: 16),
            if (result.recommendations.isNotEmpty)
              RecommendationList(recommendations: result.recommendations),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Yeni Tahmin Yap'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProbabilityCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Olasilik Dagilimi',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _buildProbabilityBar(
              context,
              label: 'Saglikli',
              probability: result.healthyProbability,
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _buildProbabilityBar(
              context,
              label: 'Hastalik Riski',
              probability: result.diseaseProbability,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProbabilityBar(
    BuildContext context, {
    required String label,
    required double probability,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text(
              '%${probability.toStringAsFixed(1)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: probability / 100,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

  Widget _buildMessageCard(BuildContext context) {
    return Card(
      color: result.isHighRisk ? Colors.red.shade50 : Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              result.isHighRisk ? Icons.warning : Icons.check_circle,
              color: result.isHighRisk ? Colors.red : Colors.green,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                result.message,
                style: TextStyle(
                  color: result.isHighRisk
                      ? Colors.red.shade700
                      : Colors.green.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
