<div align="center">

<img src="docs/banner.jpg" alt="Vigilante, a small Flutter shopping UI" width="100%">

# Vigilante · E-commerce UI in Flutter

**A small shopping front end to learn Flutter state management.**<br>
A product grid from a public demo API, product details and a cart, with state handled by Provider.

[![License](https://img.shields.io/badge/license-all%20rights%20reserved-F4A261.svg)](#-licence-and-security)
[![Status](https://img.shields.io/badge/status-learning%20project-8E7DBE)](#-known-limitations)
<br>
[![Flutter](https://img.shields.io/badge/Flutter-3.50%20checked-02569B?logo=flutter&logoColor=white)](#-flutter-and-dart-compatibility)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D2.12-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![State](https://img.shields.io/badge/state-Provider-E76F51)](https://pub.dev/packages/provider)
[![API](https://img.shields.io/badge/data-Fake%20Store%20API-2A9D8F)](https://fakestoreapi.com)
[![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS%20%7C%20Web-264653)](#-run-on-the-web)

<a href="#-run-locally"><img src="https://img.shields.io/badge/▶%20Run%20it%20in%20one%20minute-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Run it"></a>

</div>

---

Vigilante is a compact Flutter app built as an exercise in e-commerce UI and state management. It loads products from the public [Fake Store API](https://fakestoreapi.com), shows them in a grid, opens a product detail page and keeps a cart with a running total and an item count in the app bar. No backend, account or API key is needed.

## ✨ Features

| | Feature | What it does |
| :-: | --- | --- |
| 🛍️ | **Product grid** | Products with image, name and price from `https://fakestoreapi.com/products`. |
| 🔍 | **Product details** | Large image, price, description and an **Add to Cart** button. |
| 🛒 | **Cart** | Running total and item count, shared across screens with Provider. |
| 🧭 | **Drawer** | A side drawer with a country header (static for now, see limitations). |

## 📸 Screenshots

Taken from the app running on an Android phone.

<div align="center">

| Product grid | Product details | Cart |
| :-: | :-: | :-: |
| <img src="docs/screenshots/products.jpg" width="220" alt="Product grid"> | <img src="docs/screenshots/product-details.jpg" width="220" alt="Product details"> | <img src="docs/screenshots/cart.jpg" width="220" alt="Cart"> |

</div>

## 👥 Who it's for

- **Flutter learners** who want a small, readable example of fetching JSON, navigating between screens and sharing state with Provider.
- Not a production shop: there is no checkout, payment or backend.

## 🏗 Architecture

```mermaid
flowchart LR
    API["Fake Store API<br/>/products"] -- http GET --> PLV["ProductListView"]
    PLV --> PD["ProductDetails"]
    PD -- add --> Cart[("Cart<br/>ChangeNotifier")]
    Cart --> AppBar["App bar count"]
    Cart --> CV["CartView<br/>total and items"]
```

```
lib/
├── main.dart              MultiProvider setup, MaterialApp
├── models.dart/           Cart, Flags (ChangeNotifiers), Country model
└── screens/
    ├── home.dart          app bar with cart count, drawer
    ├── productlistview.dart
    ├── product_details.dart
    └── cartview.dart
```

## 🧰 Tech stack

| Layer | Technology |
|---|---|
| App | Flutter, Dart (null safe) |
| State | `provider` |
| Network | `http` |
| Images | `flutter_svg` and network images |

## ✅ Prerequisites

- Flutter with Dart 2.12 or newer (Flutter 3.50 checked).
- An Android or iOS device or emulator, or Chrome.
- Internet access to reach `fakestoreapi.com`.

## 🎯 Flutter and Dart compatibility

| | Version |
|---|---|
| Dart SDK constraint | `>=2.12.0 <3.0.0` (Dart 3 accepts it) |
| Flutter | 3.50.2 checked |

**Checked on 2026-12-10 with Flutter 3.50.2:** `flutter pub get` and `flutter build web --release` succeed, and `flutter analyze` finds no errors in `lib/`. The default `test/widget_test.dart` does not compile and needs updating. Android and iOS builds were not run for this check.

## 🔥 Firebase or AWS setup

Not needed. The app uses no Firebase or AWS services.

## ⚙️ Environment configuration

None. The only external address is the Fake Store API URL in `lib/screens/productlistview.dart`.

## 💻 Run locally

```bash
git clone https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter.git
cd E-commerce-App-Ui-using-Flutter
flutter pub get
flutter run
```

## 🤖 Build for Android

```bash
flutter build apk --release
```

The Android project is from 2021 (`compileSdkVersion 30`, `minSdkVersion 16`, application id `com.example.app`). Current Flutter may ask you to raise these; release signing is not set up.

## 🌐 Run on the web

```bash
flutter run -d chrome
flutter build web --release   # static site in build/web
```

## 🎨 Branding

- **Name:** the app bar title in `lib/screens/home.dart` and `android:label` in `AndroidManifest.xml`.
- **Colours:** the theme in `lib/main.dart` and the drawer header colour in `home.dart`.
- **Data source:** swap the API URL in `productlistview.dart` and the parsing in the same file.

## 🤝 Contributing

Small improvements are welcome: fork, branch from `main`, run `flutter analyze`, and open a pull request.

## 🗺️ Roadmap

- [x] Product grid, details and cart with Provider
- [ ] List countries from a public API with flag, name and code (the drawer is static today)
- [ ] Share the selected country over WhatsApp
- [ ] Fix the default widget test
- [ ] Update the Android project to current SDK levels

## ⚠️ Known limitations

- The country drawer is hard-coded to Afghanistan; the country list and WhatsApp sharing from the original task list were never built.
- No checkout, persistence or backend.
- The cart total title has a typo ("Toal") in `cartview.dart`.

## 🔗 Related projects

- [local-bazaar](https://github.com/vaibhavhariramani/local-bazaar): a complete multi-store commerce platform in Flutter and Firebase.
- [Ecommerce-App-using-Flutter-and-Firebase](https://github.com/vaibhavhariramani/Ecommerce-App-using-Flutter-and-Firebase): a full customer shopping app.

## 📄 Licence and security

- **Licence:** this repository has no licence file yet, so all rights are reserved by the author.
- **Security:** the app has no secrets or backend. Report any issue privately to the maintainer through [LinkedIn](https://www.linkedin.com/in/vaibhav-hariramani/).

<div align="center">
<br>
Made with ❤️ in 🇮🇳 by <a href="https://github.com/vaibhavhariramani">Vaibhav Hariramani</a>
</div>
