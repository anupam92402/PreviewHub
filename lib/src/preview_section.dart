import 'package:material_ui/material_ui.dart';

import 'util/preview_hub_colors.dart';
import 'util/preview_hub_strings.dart';

/// A collection listed on the landing screen.
enum PreviewSectionType {
  /// Widget previews.
  widgets,

  /// SVG and raster artwork.
  iconsAndImages,

  /// Font families.
  fonts,

  /// Lottie animations.
  lottie,

  /// Rive animations.
  rive,

  /// Every other bundled file: audio, video, JSON, PDF and the rest.
  other,
}

/// One card on the landing screen.
class PreviewSection {
  /// Creates a section for [type].
  const PreviewSection({
    required this.type,
    required this.title,
    required this.description,
  });

  /// Collections shown on the landing screen, in display order.
  static const List<PreviewSection> assetsList = <PreviewSection>[
    PreviewSection(
      type: PreviewSectionType.widgets,
      title: PreviewHubStrings.sectionWidgetsTitle,
      description: PreviewHubStrings.sectionWidgetsDescription,
    ),
    PreviewSection(
      type: PreviewSectionType.iconsAndImages,
      title: PreviewHubStrings.sectionIconsAndImagesTitle,
      description: PreviewHubStrings.sectionIconsAndImagesDescription,
    ),
    PreviewSection(
      type: PreviewSectionType.fonts,
      title: PreviewHubStrings.sectionFontsTitle,
      description: PreviewHubStrings.sectionFontsDescription,
    ),
    PreviewSection(
      type: PreviewSectionType.lottie,
      title: PreviewHubStrings.sectionLottieTitle,
      description: PreviewHubStrings.sectionLottieDescription,
    ),
    PreviewSection(
      type: PreviewSectionType.rive,
      title: PreviewHubStrings.sectionRiveTitle,
      description: PreviewHubStrings.sectionRiveDescription,
    ),
    PreviewSection(
      type: PreviewSectionType.other,
      title: PreviewHubStrings.sectionOtherTitle,
      description: PreviewHubStrings.sectionOtherDescription,
    ),
  ];

  /// Collection this card opens.
  final PreviewSectionType type;

  /// Label on the card.
  final String title;

  /// One-line summary under the label.
  final String description;
}

/// Visual identity of a section: its badge icon and accent gradient.
class PreviewSectionStyle {
  /// Creates a style with an [icon] and a two-stop accent.
  const PreviewSectionStyle({
    required this.icon,
    required this.accentStart,
    required this.accentEnd,
  });

  /// Glyph shown inside the badge.
  final IconData icon;

  /// First accent stop, also used for tints and ripples.
  final Color accentStart;

  /// Second accent stop.
  final Color accentEnd;

  /// Gradient painted behind the badge.
  LinearGradient get gradient => LinearGradient(
    colors: <Color>[accentStart, accentEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Style bound to [type].
  static PreviewSectionStyle of(PreviewSectionType type) => switch (type) {
    PreviewSectionType.widgets => const PreviewSectionStyle(
      icon: Icons.widgets_rounded,
      accentStart: PreviewHubColors.sky,
      accentEnd: PreviewHubColors.indigo,
    ),
    PreviewSectionType.iconsAndImages => const PreviewSectionStyle(
      icon: Icons.photo_library_rounded,
      accentStart: PreviewHubColors.indigo,
      accentEnd: PreviewHubColors.violet,
    ),
    PreviewSectionType.fonts => const PreviewSectionStyle(
      icon: Icons.text_fields_rounded,
      accentStart: PreviewHubColors.amber,
      accentEnd: PreviewHubColors.orange,
    ),
    PreviewSectionType.lottie => const PreviewSectionStyle(
      icon: Icons.animation_rounded,
      accentStart: PreviewHubColors.pink,
      accentEnd: PreviewHubColors.rose,
    ),
    PreviewSectionType.rive => const PreviewSectionStyle(
      icon: Icons.auto_awesome_motion_rounded,
      accentStart: PreviewHubColors.teal,
      accentEnd: PreviewHubColors.cyan,
    ),
    PreviewSectionType.other => const PreviewSectionStyle(
      icon: Icons.folder_open_rounded,
      accentStart: PreviewHubColors.slate,
      accentEnd: PreviewHubColors.slateLight,
    ),
  };
}
