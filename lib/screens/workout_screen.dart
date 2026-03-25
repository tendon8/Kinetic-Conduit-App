import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_container.dart';
import '../widgets/kinetic_button.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: AppTheme.onSurface),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "High-Intensity",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                children: [
                  _buildLargeDisplay(context),
                  const SizedBox(height: 48),
                  _buildWorkoutItem(context, "Warm up", "5:00", isActive: false),
                  const SizedBox(height: 16), // Using spacing instead of 1px border
                  _buildWorkoutItem(context, "Sprints", "10:00", isActive: true),
                  const SizedBox(height: 16),
                  _buildWorkoutItem(context, "Recovery", "3:00", isActive: false),
                  const SizedBox(height: 16),
                  _buildWorkoutItem(context, "Cool down", "5:00", isActive: false),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: KineticButton(
                text: "PAUSE",
                type: ButtonType.secondary,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLargeDisplay(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                "12:45",
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppTheme.primary,
                    ),
              ),
            ],
          ),
          Text(
            "TIME ELAPSED",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.onSurface.withOpacity(0.6),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutItem(BuildContext context, String title, String time, {required bool isActive}) {
    return Container(
      padding: const EdgeInsets.all(20),
      // Using background color shift and spacing to separate items instead of 1px border
      decoration: BoxDecoration(
        color: isActive ? AppTheme.surfaceContainerHighest : AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: isActive ? Border.all(color: AppTheme.primary.withOpacity(0.5), width: 1.5) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: isActive ? AppTheme.onSurface : AppTheme.onSurface.withOpacity(0.7),
                ),
          ),
          Text(
            time,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isActive ? AppTheme.primary : AppTheme.onSurface.withOpacity(0.5),
                ),
          ),
        ],
      ),
    );
  }
}
