## 0.0.6
- Migrated from `package:flutter/material.dart` to `package:material_ui/material_ui.dart`; newer Flutter releases deprecate the old import.
- **Breaking:** now requires Flutter `>=3.47.0` and Dart `^3.13.0`.

## 0.0.5
- Added a state machine inputs panel to the Rive detail page: switches, number fields and trigger buttons that stay in sync with the animation.
- Added a Rive events button to the app bar, with a count badge and a sheet listing each event the animation reports.
- Added a baseline toggle to the Fonts screen and a note naming the weights a family has no file for.
- Added a font comparison screen: two families side by side at the same weight and sizes, noting when a missing weight falls back to the nearest one.

## 0.0.4
- Enhanced the Lottie detail page with playback speed, loop or once, and background choice.
- Added a background choice to the Rive detail page.

## 0.0.3
- Added a global search option to the landing screen, along with recently viewed widgets.
- Introduced an Other section covering assets such as PDFs, JSON files, and audio files for better visibility.
- Added an asset size breakdown for better visualisation of each asset type.
- Enhanced the icon and image detail page with tint, background, and multiple size previews.

## 0.0.2
- Thumbnail preview in screens and widgets 
- Filtering non-lottie json 

## 0.0.1

- First release, with five collections: widgets, icons and images, fonts,
  Lottie and Rive.
- Components and screens are registered through `PreviewHubConfig`; bundled
  assets are discovered from the asset and font manifests.
