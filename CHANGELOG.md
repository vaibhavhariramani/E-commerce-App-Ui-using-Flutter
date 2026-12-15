# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses
[Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added
- Material 3 design with a light and a dark theme that follow the system.
- Category filter chips, star ratings and a responsive grid that also works
  on desktop.
- Cart quantities with plus and minus steppers, an item-count badge and an
  empty state.
- `PRODUCTS_URL` build setting to point the app at another product API.
- Error screen with a retry button when products can't be loaded.
- Unit and widget tests, a Playwright screenshot tool, Docker image, CI,
  release-on-tag, GitHub Pages and container workflows, Dependabot.
- MIT license, contributing guide, code of conduct and security policy.

### Changed
- Upgraded to Dart 3 / Flutter 3.50 and regenerated the Android and iOS
  projects (Android id `com.vaibhav.vigilante.app`).
- The catalogue is fetched once instead of on every rebuild.
- Prices are shown consistently in US dollars, the currency of the API, and
  cart totals are summed in cents so they never show rounding noise.

### Fixed
- Layout error on the product details page caused by `Expanded` outside a `Flex`.
- "Cart Toal" typo in the cart title.
- The widget test, which tested a counter app that no longer existed.

### Removed
- The navigation drawer with a hard-coded country and a "Change Country"
  item that did nothing.
