# FlClash UI / Motion Port (Android)

This port brings FlClash's reusable Flutter UI layer and its mobile page-motion
language into md3Music. The integration is gated to Android phones; Android TV,
desktop, and other platforms retain their existing navigation and presentation
paths.

## Directly copied source

The reusable source from FlClash `lib/ui/**` is copied into `lib/flclash_ui/`:

- `Scaffold` and its app-bar action/search morph implementation
- `ListItem` (default, toggle, checkbox, options, input and nested-page actions)
- nested sheets, setting text cards, empty-state illustrations and app glyphs
- QR rendering/helpers, profile scope, fonts, emoji and delay-color helpers

The upstream GPL-3.0 license and source/version attribution are preserved in
`third_party/FlClash_UI/`.

## Android integration points

- The phone bottom navigation uses Prism's FlClash `NavigationBar` and
  `AnimatedGlyph`, while preserving md3Music's configurable tab IDs and tab
  ordering.
- Ordinary pushed pages use Prism `CardPageRoute`, bringing the card/spring
  entrance, drag-back and route snapshot behavior to Android phone navigation.
- The Settings root uses the copied FlClash `Scaffold` in the non-glass Android
  presentation path. Its existing settings state, sections, actions and body
  remain md3Music-owned.
- Shared settings controls use copied `ListItem.toggle`; shared Android icon
  buttons add Prism `ElasticPress` while retaining md3Music's Material hit target,
  tooltip and ripple semantics.

## Deliberate compatibility boundaries

- Player expansion, the custom detail/pane route system, and sheet-owned
  navigation keep their dedicated route choreography.
- Search and single-column detail routes that contain `PlaylistCoverHero` keep
  Flutter's native `MaterialPageRoute` Hero measurement path. Prism's card route
  paints its first frame differently, so replacing these routes would break
  their existing cover-flight endpoints.
- Existing liquid-glass-specific surfaces, TV focus behavior, desktop layouts,
  and non-Android UI remain intact rather than being overwritten by a mobile
  presentation layer.
- FlClash's `plugins/prism_ui` submodule was empty in the provided archive. This
  port uses md3Music's vendored Prism source and adds a narrowly scoped
  `prism_compat.dart` adapter for the newer list-inset metrics. The vendored
  `DecorationListItem` gains optional `minHeight` and `alignment` passthroughs;
  their defaults preserve the previous behavior.

## Build verification

The source was statically checked for relative imports, route-helper imports,
FlClash package references, and whitespace issues. The environment used for this
port did not contain the Flutter or Dart SDK, so `flutter analyze` and an Android
APK build could not be run here. The Android build remains to be verified with a
Flutter 3.44+/Dart 3.12-compatible toolchain as required by the project's
`pubspec.yaml`.
