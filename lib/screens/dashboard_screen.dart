import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bio_metric_ring.dart';
import '../widgets/progress_card.dart';
import '../widgets/kinetic_button.dart';
import 'workout_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 48),
              const Center(
                child: Hero(
                  tag: 'bio-metric',
                  child: BioMetricRing(
                    fitnessPercent: 0.82,
                    nutritionPercent: 0.65,
                  ),
                ),
              ),
              const SizedBox(height: 48),
              Text(
                "TODAY'S METRICS",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.secondary,
                    ),
              ),
              const SizedBox(height: 16),
              const ProgressCard(
                title: "Calories Burned",
                value: "840",
                unit: "KCAL",
                progress: 0.84,
              ),
              const SizedBox(height: 16),
              const ProgressCard(
                title: "Distance",
                value: "3.2",
                unit: "MILES",
                progress: 0.60,
              ),
              const SizedBox(height: 48),
              KineticButton(
                text: "START WORKOUT",
                onPressed: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) => const WorkoutScreen(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        return SlideTransition(
                          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOutQuart,
                          )),
                          child: child,
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "TUESDAY, OCT 24",
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.onSurface.withOpacity(0.5),
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              "System Ready.",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ],
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.surfaceVariant,
            border: Border.all(color: AppTheme.primary.withOpacity(0.3), width: 1),
          ),
          child: const Icon(Icons.person_outline, color: AppTheme.primary),
        )
      ],
    );
  }
}
