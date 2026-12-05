# FlClash UI source attribution

This directory records the provenance of the FlClash UI sources copied into
`lib/flclash_ui/`.

- Upstream: https://github.com/chen08209/FlClash
- Upstream version in the supplied archive: `0.9.5+2026110401`
- License: GNU General Public License v3.0; see `LICENSE` in this directory.
- Directly copied: FlClash `lib/ui/**` (reusable presentation widgets,
  scaffold/search transitions, list and sheet primitives, QR helpers, glyphs,
  and supporting UI utilities).
- Local adaptation: the one FlClash package import in
  `null_status_illustration.dart` now points to `package:md3music/...`.
- Shared dependency: FlClash's `plugins/prism_ui` Git submodule was empty in
  the supplied source archive. The port uses md3Music's existing vendored
  `third_party/prism_ui` dependency instead; no FlClash business logic or
  Clash/VPN services are imported.

The md3Music project retains its own top-level license. These copied files
remain subject to the upstream GPL-3.0 terms recorded above.
