import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Seed of the color scheme the gallery renders with.
const gallerySeed = Color(0xFF0B57D0);

/// Logical size of the gallery surface, rendered at [galleryPixelRatio].
const gallerySize = Size(412, 915);

/// Pixel ratio of the gallery surface.
const galleryPixelRatio = 2.0;

/// The texts the gallery shows.
typedef GalleryLabels = ({
  String shapes,
  String controls,
  String on,
  String off,
  String today,
  String upcoming,
  String progress,
  String save,
  String delete,
});

/// Renders [ComponentGallery] in [brightness] on [tester] and lets the
/// entrance animations finish.
Future<void> pumpGallery(
  WidgetTester tester, {
  required Brightness brightness,
  required GalleryLabels labels,
}) async {
  tester.view.physicalSize = gallerySize * galleryPixelRatio;
  tester.view.devicePixelRatio = galleryPixelRatio;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(AppTheme.scheme(gallerySeed, brightness)),
      home: ComponentGallery(labels),
    ),
  );
  // The waves loop forever, so settling would never end.
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The main components of the design system on one screen.
class ComponentGallery extends StatelessWidget {
  /// The gallery with its texts in [labels].
  const new(this.labels, {super.key});

  /// Texts shown.
  final GalleryLabels labels;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: cs.canvas,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          HeroSurface(
            primaryShape: MShape.cookie9,
            child: Row(
              children: [
                const AppLogo(semanticsLabel: 'Momentum', size: 56),
                const SizedBox(width: AppSpacing.md),
                Text(
                  'Momentum',
                  style: text.headlineMedium!.copyWith(
                    color: HeroSurface.foreground(cs),
                  ),
                ),
              ],
            ),
          ),
          SectionHeader(labels.shapes),
          Wrap(
            spacing: AppSpacing.smMd,
            runSpacing: AppSpacing.smMd,
            children: [
              for (final shape in [
                MShape.cookie9,
                MShape.sunny,
                MShape.flower,
                MShape.clover8,
                MShape.gem,
                MShape.pentagon,
              ])
                ShapeIcon(
                  shape: shape,
                  color: cs.primaryContainer,
                  icon: Icons.star_rounded,
                  iconColor: cs.onPrimaryContainer,
                ),
            ],
          ),
          SectionHeader(labels.controls),
          SegmentedGroup(
            children: [
              SwitchTile(
                icon: Icons.notifications_rounded,
                title: labels.on,
                value: true,
                onChanged: (_) {},
              ),
              SwitchTile(
                icon: Icons.vibration_rounded,
                title: labels.off,
                value: false,
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              ChoiceChip(
                avatar: const ChipAvatar(Icons.today_rounded, selected: true),
                label: Text(labels.today),
                selected: true,
                onSelected: (_) {},
              ),
              ChoiceChip(
                avatar: const ChipAvatar(
                  Icons.upcoming_rounded,
                  selected: false,
                ),
                label: Text(labels.upcoming),
                selected: false,
                onSelected: (_) {},
              ),
            ],
          ),
          SectionHeader(labels.progress),
          Row(
            children: [
              WavyCircularProgress(
                value: 0.62,
                size: 96,
                color: cs.primary,
                trackColor: cs.primaryContainer,
                semanticsLabel: labels.progress,
                child: Text('62%', style: text.titleMedium),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: WavyLinearProgress(
                  value: 0.4,
                  color: cs.tertiary,
                  trackColor: cs.tertiaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          EditorActions(
            primaryLabel: labels.save,
            primaryIcon: Icons.check_rounded,
            onPrimary: () {},
            deleteLabel: labels.delete,
            onDelete: () {},
          ),
        ],
      ),
    );
  }
}
