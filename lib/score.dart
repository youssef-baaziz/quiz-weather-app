import 'package:flutter/material.dart';

class ScoreView extends StatelessWidget {
  final int score;
  final int total;
  final VoidCallback onRestart;

  const ScoreView({
    super.key,
    required this.score,
    required this.total,
    required this.onRestart,
  });

  String getFeedback() {
    final percent = score / total;
    if (percent == 1.0) {
      return "Perfect! 🎉";
    } else if (percent >= 0.8) {
      return "Great job! 👍";
    } else if (percent >= 0.5) {
      return "Good effort!";
    } else {
      return "Keep practicing!";
    }
  }

  @override
  Widget build(BuildContext context) {
    final percent = ((score / total) * 100).toStringAsFixed(0);
    final theme = Theme.of(context);
    return Center(
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                score == total
                    ? Icons.emoji_events
                    : (score / total >= 0.5
                        ? Icons.emoji_emotions
                        : Icons.sentiment_satisfied),
                size: 80,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                getFeedback(),
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Your Score',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                '$score / $total',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$percent%',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: onRestart,
                icon: const Icon(Icons.refresh),
                label: const Text('Restart Quiz'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: theme.textTheme.titleMedium,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
