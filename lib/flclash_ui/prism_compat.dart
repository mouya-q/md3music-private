import 'package:flutter/widgets.dart';
import 'package:prism_ui/metrics.dart' as prism_metrics;

/// Small compatibility surface for FlClash UI sources ported against a newer
/// Prism UI metrics API. The vendored md3Music Prism revision predates the
/// upstream ListInsets helper, so keep the same compact/regular/wide breakpoints
/// local to the copied FlClash layer instead of changing existing app metrics.
class FlClashListInsets {
  const FlClashListInsets._({required this.margin, required this.leading});

  static const compact = FlClashListInsets._(margin: 16, leading: 16);
  static const regular = FlClashListInsets._(margin: 20, leading: 16);
  static const wide = FlClashListInsets._(margin: 20, leading: 20);

  final double margin;
  final double leading;
  double get trailing => margin;

  static FlClashListInsets of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width > 402) return wide;
    if (width >= 400) return regular;
    return compact;
  }
}

extension FlClashPrismMetricsCompatibility on BuildContext {
  FlClashListInsets get listInsets => FlClashListInsets.of(this);
}

// The upstream ListItem leaves these nullable so Prism supplies its own
// defaults. This older vendored Prism revision requires concrete values on
// ListRow, so forward the exact defaults instead of changing row geometry.
const double kFlClashListRowMinHeight = prism_metrics.listRowMinHeight;
const double kFlClashListRowVerticalPadding =
    prism_metrics.listRowVerticalPadding;
const double kFlClashListTwoLineRowVerticalPadding =
    prism_metrics.listRowVerticalPadding;

// Upstream's newer Prism exposes `Checkbox.edgeInset` / `Switch.edgeInset`: how
// far each control's drawable sits inside its tap target, so a list row can pull
// its trailing padding back by that much and keep the glyph optically aligned.
// This vendored revision draws both controls centred in a 48 dp target whose
// visible box/track is smaller, so the same insets are (48 - drawable) / 2:
//   Checkbox: target 48, press region radius (48/2 - 4) => 20 dp box    => 14
//   Switch:   target 48 high, 32 dp track (4 dp either side)             => (48-32)/2 = 8
// Kept local to the copied FlClash layer so app-wide row geometry is untouched.
const double kFlClashCheckboxEdgeInset = 14.0;
const double kFlClashSwitchEdgeInset = 8.0;