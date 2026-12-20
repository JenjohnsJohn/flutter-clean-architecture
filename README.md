# flutter-clean-architecture

Flutter reorder suggestions with an injected stock repository.

**Developer preview · MIT**

A stock adapter supplies four packs and the target is ten. The use case computes the gap. Replace the adapter in main to change the stock source without editing the widget.

Use stable Flutter. In a separate directory run `flutter create --project-name flutter_clean_architecture demo`. Replace the generated lib, test and pubspec.yaml with this project’s versions, then run `flutter run` from demo.

## Check locally

```sh
flutter pub get
flutter analyze lib test
flutter test
```

See [next steps](ROADMAP.md) and [contribution guidance](CONTRIBUTING.md).
