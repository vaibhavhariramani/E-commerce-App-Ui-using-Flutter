# Contributing

Thanks for helping out. Bug reports, fixes, UI polish and small features are
all welcome, and this repo is a friendly place for a first Flutter PR.

## Reporting a bug or asking for a feature

Open an issue and pick the matching template. For bugs, include the Flutter
version (`flutter --version`), the platform and the steps to reproduce.

## Making a change

1. Fork the repo and branch from `main` (`git checkout -b fix/short-description`).
2. Run the app: `flutter pub get && flutter run -d chrome`. No keys or accounts
   are needed.
3. Keep the change focused, match the existing style and run:
   ```bash
   flutter analyze
   flutter test
   ```
4. For UI changes, refresh the screenshots (see `tool/screenshots/capture.mjs`;
   CI also uploads a fresh set as an artifact on every pull request).
5. Open a pull request against `main`, describe what changed and how you
   tested it.

## Security issues

Please don't open a public issue for a security problem; see
[SECURITY.md](SECURITY.md).

## License

By contributing you agree that your contributions are licensed under the
MIT License in this repository.
