import 'package:app_ui/src/components/shapes/shape_blob.dart';
import 'package:app_ui/src/components/shapes/spinning_shape.dart';
import 'package:app_ui/src/motion/entrance.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Empty state with a composed shape illustration instead of stock art.
class EmptyState extends StatelessWidget {
  /// Explains why there is nothing here, with an optional [action].
  const new({
    required this.icon,
    required this.title,
    required this.message,
    super.key,
    this.action,
    this.shape = MShape.clover4,
    this.graphic,
  });

  /// Icon at the center of the illustration.
  final IconData icon;

  /// Headline.
  final String title;

  /// Supporting text.
  final String message;

  /// What the user can do about it.
  final Widget? action;

  /// Shape behind the icon.
  final MShape shape;

  /// Replaces the spinning shape at the center.
  final Widget? graphic;

  /// Size of the illustration.
  static const illustrationSize = Size(168, 140);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Entrance(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.fromSize(
              size: illustrationSize,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: AppSpacing.sm,
                    child: ShapeBlob(
                      shape: MShape.cookie9,
                      color: cs.secondaryContainer,
                      size: AppSizes.glyphXl,
                    ),
                  ),
                  Positioned(
                    right: AppSpacing.xs,
                    bottom: 0,
                    child: ShapeBlob(
                      shape: MShape.sunny,
                      color: cs.surfaceContainerHighest,
                      size: AppSizes.glyphMd,
                    ),
                  ),
                  Align(
                    child:
                        graphic ??
                        SpinningShape(
                          shape: shape,
                          color: cs.primaryContainer,
                          size: AppSizes.glyphXxl,
                          child: Icon(
                            icon,
                            size: AppSizes.glyphSm,
                            color: cs.onPrimaryContainer,
                          ),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(title, style: text.headlineSmall, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            Text(
              message,
              style: text.bodyLarge!.copyWith(color: cs.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: AppSpacing.lgXl),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
