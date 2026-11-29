# Changelog

## Unreleased

- Build against KWin 6.8, which added an argument to
  `InputDevice::pointerAxisChanged`; the signature is chosen at configure time.
- Keep scrolling when pointer focus moves between surfaces of the same window
  (embedded video, web views and other subsurfaces) instead of cancelling.
- Allow scrolling inside scrollable popups and Plasma applet popups such as the
  launcher and clipboard; menus, tooltips and notifications stay excluded.
- Never start a session when no surface has pointer focus.
- Report the real project version in the effect's debug output.
- `local-install.sh` rebuilds from scratch after KWin upgrades and uses all CPU
  cores; `local-disable.sh` finds qdbus under its Fedora and other names.
- CI also builds and tests on Fedora to catch KWin API changes early.

## 0.1.1

- Rename the project, package, and desktop effect to Ballsack Scroll.
- Publish a signed pacman repository with a one-time setup script.
- Preserve existing scroll preferences across the plugin rename.
- Replace the former kwin-smooth-autoscroll package during upgrades.

## 0.1.0 — first public preview

- Preserve native quick middle clicks without requiring modifiers.
- Hold or middle-drag to scroll; release or Escape to stop.
- Keep the real pointer free and visible while scroll events remain at the
  activation point, including across sidebars and window boundaries.
- Blend both axes through a circular dead zone, with smooth acceleration and
  immediate stopping and direction reversal.
- Add authored SVG artwork with a translucent grey disc and a subtle gleam.
- Scale the anchor relative to its screen; default to 30 pixels on 1440p.
- Provide a stable plugin ID, reproducible source archive, Arch package recipe,
  checksums, AUR metadata, and isolated runtime regressions.

Forked from KWin AutoScroll 0.1.7. This version starts a separate release series.
