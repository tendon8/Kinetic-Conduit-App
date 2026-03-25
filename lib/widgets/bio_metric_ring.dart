import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../theme/app_theme.dart';

class BioMetricRing extends StatelessWidget {
  final double fitnessPercent;
  final double nutritionPercent;

  const BioMetricRing({
    super.key,
    required this.fitnessPercent,
    required this.nutritionPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surfaceContainerHighest,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 20,
            offset: Offset(0, 10),
          )
        ],
      ),
      padding: const EdgeInsets.all(24.0),
      child: CircularPercentIndicator(
        radius: 100.0,
        lineWidth: 12.0,
        animation: true,
        percent: fitnessPercent,
        circularStrokeCap: CircularStrokeCap.round,
        linearGradient: const LinearGradient(
          colors: [AppTheme.primary, AppTheme.primaryContainer],
        ),
        backgroundColor: AppTheme.surfaceLowest,
        center: CircularPercentIndicator(
          radius: 75.0,
          lineWidth: 12.0,
          animation: true,
          percent: nutritionPercent,
          circularStrokeCap: CircularStrokeCap.round,
          linearGradient: const LinearGradient(
            colors: [AppTheme.secondary, AppTheme.secondaryDim],
          ),
          backgroundColor: AppTheme.surfaceLowest,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "${(fitnessPercent * 100).toInt()}%",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 32,
                      height: 1.0,
                    ),
              ),
              Text(
                "FITNESS",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.primary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
