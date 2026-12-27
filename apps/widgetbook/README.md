# Sousvite Widgetbook

Every `design_system` component with args, in the light, dark, and cooking themes, at any text scale, and on phone, tablet, and desktop viewports. Published to https://tytaniumdev.github.io/Sousvite/ from `main`.

```sh
flutter run -d chrome   # in apps/widgetbook
```

Built on Widgetbook 4's generated stories. To add a component:

1. Write `lib/src/<folder>/<name>.stories.dart`, shaped like its neighbors: a `Meta` for the widget's constructor, optional `defaults` (most frame the story with `Preview.phone` or `Preview.fit`), and one `$Name` story per state worth seeing. The folder is where it shows in the navigation.
2. Run `dart run build_runner build --workspace` at the repo root. It writes the story's `.stories.g.dart` and adds the component to `lib/components.g.dart`.
3. Bump the count in `test/src/widgetbook_config_test.dart`.

`build.yaml` turns off the telemetry builder that Widgetbook's generator otherwise runs on every build.
