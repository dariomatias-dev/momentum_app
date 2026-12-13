import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// One headline number with what it counts.
class StatTile extends StatelessWidget {
  /// [value] over [label].
  const new({
    required this.value,
    required this.label,
    required this.icon,
    required this.shape,
    required this.accent,
    required this.onAccent,
    super.key,
    this.onTap,
  });

  /// The number.
  final int value;

  /// What it counts.
  final String label;

  /// Its icon.
  final IconData icon;

  /// Shape behind the icon.
  final MShape shape;

  /// Fill of the shape.
  final Color accent;

  /// Color of the icon.
  final Color onAccent;

  /// Opens what the number is about.
  final VoidCallback? onTap;

  static const _glyphSize = 44.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      color: scheme.card,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShapeIcon(
                shape: shape,
                color: accent,
                icon: icon,
                iconColor: onAccent,
                size: _glyphSize,
              ),
              const SizedBox(height: AppSpacing.smMd),
              AnimatedNumber(
                value: value,
                style: text.displaySmall!.emphasized.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              Text(
                label,
                style: text.labelLarge!.copyWith(color: scheme.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
