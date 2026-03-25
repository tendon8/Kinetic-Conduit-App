import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ButtonType { primary, secondary, tertiary }

class KineticButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ButtonType type;

  const KineticButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    if (type == ButtonType.tertiary) {
      return TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppTheme.secondary,
              ),
        ),
      );
    }

    final isPrimary = type == ButtonType.primary;
    final textStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: isPrimary ? AppTheme.background : AppTheme.onSurface,
          fontWeight: FontWeight.bold,
        );

    final buttonBase = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32), // rounded-full
        gradient: isPrimary
            ? const LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryContainer],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: !isPrimary ? AppTheme.surfaceVariant : null,
        border: !isPrimary
            ? Border.all(color: AppTheme.onSurface.withOpacity(0.15), width: 1.5) // Ghost border
            : null,
      ),
      child: Center(
        child: Text(text, style: textStyle),
      ),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onPressed,
        child: buttonBase,
      ),
    );
  }
}
