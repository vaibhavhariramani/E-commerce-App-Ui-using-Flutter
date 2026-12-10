# Security policy

## Supported versions

Only the latest release and the `main` branch receive fixes.

## Reporting a vulnerability

Please **do not open a public issue**. Use
[GitHub private vulnerability reporting](https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter/security/advisories/new)
or contact the maintainer through the details on
[their GitHub profile](https://github.com/vaibhavhariramani). You should get a
reply within a week.

## What the app does with data

- It reads a public product list from the [Fake Store API](https://fakestoreapi.com)
  (or the URL set with `--dart-define=PRODUCTS_URL`).
- The cart lives in memory only. There are no accounts, no payments, no
  analytics and nothing is sent anywhere.
- The repository holds no API keys, keystores or other secrets. Release
  signing keys are read from GitHub repository secrets.
