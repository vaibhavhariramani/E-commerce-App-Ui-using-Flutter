<div align="center">

<img src="docs/banner.jpg" alt="Vigilante: a clean Flutter shopping UI" width="100%">

<h3>A clean, open-source Flutter shopping UI you can read in an afternoon.<br>Product grid, details and a cart on Material 3 and Provider, running on Android, iOS, web and desktop browsers.</h3>

[![CI](https://img.shields.io/github/actions/workflow/status/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/ci.yml?branch=main&label=CI&logo=githubactions&logoColor=white&color=E63946)](https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/actions/workflows/ci.yml)
[![Latest release](https://img.shields.io/github/v/release/vaibhavhariramani/E-commerce-App-Ui-using-Flutter?color=E63946&logo=github)](https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/releases)
[![Downloads](https://img.shields.io/github/downloads/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/total?color=E63946&logo=android&logoColor=white)](https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-1D3557)](LICENSE)
<br>
[![Flutter 3.50](https://img.shields.io/badge/Flutter-3.50-1D3557?logo=flutter&logoColor=white)](https://flutter.dev)
[![Platforms](https://img.shields.io/badge/platforms-Android%20%C2%B7%20iOS%20%C2%B7%20Web-1D3557)](#-get-the-app)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-457B9D)](CONTRIBUTING.md)
[![Stars](https://img.shields.io/github/stars/vaibhavhariramani/E-commerce-App-Ui-using-Flutter?style=flat&color=457B9D&logo=github)](https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/stargazers)

<a href="https://vaibhavhariramani.github.io/E-commerce-App-Ui-using-Flutter/"><img src="https://img.shields.io/badge/Try%20the%20web%20demo-E63946?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Try the web demo"></a>
<a href="https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/releases/latest"><img src="https://img.shields.io/badge/Download%20APK-1D3557?style=for-the-badge&logo=android&logoColor=white" alt="Download APK"></a>
<a href="#-docker"><img src="https://img.shields.io/badge/Run%20with%20Docker-457B9D?style=for-the-badge&logo=docker&logoColor=white" alt="Run with Docker"></a>

</div>

---

**Vigilante** is a small storefront built to show how a real Flutter shopping UI fits together: a catalogue loaded from a REST API, category filters, a product page and a cart with quantities and totals, all in about 600 lines of readable Dart. It uses the public [Fake Store API](https://fakestoreapi.com), so it runs with no backend, account or API key. Fork it as a starter, use it to learn Provider, or point it at your own product API with one build flag.

## ✨ Features

| | Feature | Why it matters |
| :-: | --- | --- |
| 🛍️ | **Product grid** | A responsive grid that fits two columns on a phone and more on a tablet or desktop. |
| 🏷️ | **Category filters** | Chips built from the data itself, so new categories appear without code changes. |
| ⭐ | **Ratings and details** | Price, rating, review count and description on a clean product page. |
| 🛒 | **Cart with quantities** | Plus and minus steppers, a live badge in the app bar and totals that are exact to the cent. |
| 🌗 | **Light and dark themes** | Material 3 themes from one brand colour, following the system setting. |
| 🔌 | **Bring your own API** | `--dart-define=PRODUCTS_URL=...` points the app at any API with the same JSON shape. |
| 🧯 | **Friendly errors** | A clear message and a retry button when the catalogue can't load. |
| 🧪 | **Tested** | Unit tests for the cart and API client, plus a widget test with a mocked HTTP client. |

## 📸 Screenshots

Taken with Playwright at 2x from the release web build, showing live data from the Fake Store API ([`tool/screenshots`](tool/screenshots/capture.mjs); CI re-captures them on every pull request).

<div align="center">

| Catalogue | Product | Cart | Filtered |
| :-: | :-: | :-: | :-: |
| <img src="docs/screenshots/home.jpg" width="190" alt="Catalogue"> | <img src="docs/screenshots/product.jpg" width="190" alt="Product details"> | <img src="docs/screenshots/cart.jpg" width="190" alt="Cart"> | <img src="docs/screenshots/category.jpg" width="190" alt="Electronics filter"> |

</div>

<details>
<summary><b>🌙 Dark mode</b></summary>
<br>
<div align="center">

| Catalogue | Product | Cart | Filtered |
| :-: | :-: | :-: | :-: |
| <img src="docs/screenshots/home-dark.jpg" width="190" alt="Catalogue, dark"> | <img src="docs/screenshots/product-dark.jpg" width="190" alt="Product details, dark"> | <img src="docs/screenshots/cart-dark.jpg" width="190" alt="Cart, dark"> | <img src="docs/screenshots/category-dark.jpg" width="190" alt="Electronics filter, dark"> |

</div>
</details>

<details>
<summary><b>🖥️ Desktop</b></summary>
<br>
<div align="center">

<img src="docs/screenshots/desktop-home.jpg" width="720" alt="Catalogue on desktop"><br><br>
<img src="docs/screenshots/desktop-product.jpg" width="720" alt="Product on desktop">

</div>
</details>

## 📲 Get the app

| Platform | How | Status |
| --- | --- | --- |
| 🌐 **Web** | [GitHub Pages demo](https://vaibhavhariramani.github.io/E-commerce-App-Ui-using-Flutter/) | Deployed by the Pages workflow once this setup is on `main` and Pages is enabled |
| 🤖 **Android** | APK from [Releases](https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/releases) | Built on every `v*` tag; no release published yet |
| 🍎 **iOS** | [Build from source](#%EF%B8%8F-build-from-source) | Not on the App Store |
| 🐳 **Docker** | [`ghcr.io/vaibhavhariramani/e-commerce-app-ui-using-flutter`](#-docker) | Published from `main` once this setup is merged |

## 🐳 Docker

```bash
docker run --rm -p 8080:80 ghcr.io/vaibhavhariramani/e-commerce-app-ui-using-flutter
```

Open <http://localhost:8080>. To build it yourself, or against your own API:

```bash
docker build -t vigilante --build-arg PRODUCTS_URL=https://your-api.example/products .
```

## 🛠️ Build from source

You need **Flutter 3.50** (Dart 3). For mobile, add Android Studio or Xcode.

```bash
git clone https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter.git
cd E-commerce-App-Ui-using-Flutter
flutter pub get
flutter run -d chrome          # or an Android or iOS device
```

```bash
flutter test                   # unit and widget tests
flutter build web --release    # static site in build/web
flutter build apk --release    # Android APK
```

**Your own product API.** Any endpoint that returns a JSON array of `{id, title, price, description, category, image, rating: {rate, count}}` works:

```bash
flutter run --dart-define=PRODUCTS_URL=https://your-api.example/products
```

**Checked for this README:** `flutter analyze` reports infos only (Flutter 3.50 suggests the new `material_ui` import), `flutter test` passes (4 tests), and `flutter build web --release` succeeds on Flutter 3.50.2. The Android and iOS projects were regenerated for Flutter 3.50 (id `com.vaibhav.vigilante.app`) but not built for this README; release APKs are built by the release workflow.

## 🧭 How it works

```mermaid
flowchart LR
    API[(Fake Store API<br>/products)] -->|HTTP GET once| PA[ProductApi]
    PA --> HS[HomeScreen<br>grid + category chips]
    HS -->|tap| PS[ProductScreen]
    PS -->|Add to cart| C{{Cart<br>ChangeNotifier}}
    C -->|notifies| B[CartButton badge]
    C -->|notifies| CS[CartScreen<br>steppers + total]
```

```
lib/
├── main.dart              providers and themes
├── theme.dart             brand colour, Material 3 themes, money format
├── models/
│   ├── product.dart       Fake Store JSON → Product
│   └── cart.dart          cart lines, quantities, totals in cents
├── services/
│   └── product_api.dart   HTTP client, PRODUCTS_URL setting
├── screens/               home, product, cart
└── widgets/               product card, product image, cart button
test/                      cart, API client and widget tests
tool/screenshots/          Playwright capture for this README
```

**The clever part:** everything that changes lives in one `Cart` `ChangeNotifier`, and only the widgets that show cart data listen to it, so adding an item re-renders the badge and the cart, not the catalogue. The catalogue is fetched once in `initState`, so cart changes never trigger a network call. Money is added up in whole cents, so a cart of $109.95 + $22.30 + $109.00 shows exactly `$241.25`, never floating-point noise like `241.24999999999997`. And because `ProductApi` takes an injectable `http.Client`, the widget test runs the real screens against a mocked API.

## 🗺️ Roadmap

- [x] Dart 3, Flutter 3.50, Material 3
- [x] Light and dark themes
- [x] Category filters and ratings
- [x] Cart quantities and exact totals
- [x] Tests, CI, Docker image and release workflow
- [ ] Search
- [ ] Keep the cart between sessions
- [ ] Wishlist
- [ ] Checkout flow against a mock payment API
- [ ] Localised prices and currencies

## 🤝 Contributing

Contributions of every size are welcome, and this is a good repo for a first Flutter pull request. Read [CONTRIBUTING.md](CONTRIBUTING.md) and the [Code of Conduct](CODE_OF_CONDUCT.md), then open a PR against `main`.

Looking for a full app with a backend? See [Local Bazaar](https://github.com/vaibhavhariramani/local-bazaar), the multi-store marketplace with a customer app, admin panel and [rider app](https://github.com/vaibhavhariramani/delivery-app-using-flutter).

## 🔐 Privacy & security

- No accounts, payments, analytics or tracking. The cart stays in memory on your device.
- The only network calls are to the product API and its image URLs.
- No API keys or secrets are in the repository. See [SECURITY.md](SECURITY.md) to report a vulnerability privately.

## 📄 License

[MIT](LICENSE) © 2026 Vaibhav Hariramani. Product data and images come from the [Fake Store API](https://fakestoreapi.com) and are used for demonstration only. See [CHANGELOG.md](CHANGELOG.md) for what's new.

---

<div align="center">

**If this project helps you, please give it a ⭐. It helps others find it.**

<a href="https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/stargazers"><img src="https://img.shields.io/github/stars/vaibhavhariramani/E-commerce-App-Ui-using-Flutter?style=for-the-badge&color=E63946&logo=github" alt="Star on GitHub"></a>

Made with ❤️ in 🇮🇳 by [Vaibhav Hariramani](https://github.com/vaibhavhariramani)

</div>
