# Main Library

Main Library provides shared Flutter components for building paginated views,
handling common UI states, and working with API responses.

## Installation

Requires Flutter 3.32 or later and Dart 3.8 or later.

```sh
flutter pub add main_library
```

## Usage

Import `package:main_library/main_library.dart` for standard response models and
debounce hooks. Import individual components as needed, for example
`package:main_library/paging/base_paging_widget.dart` for paginated views or
`package:main_library/components/map/map_view_component.dart` for Google Maps.

```dart
import 'package:main_library/main_library.dart';

final response = BaseErrorResponse.fromJson({
  'status': false,
  'message': 'Unable to load results',
});
```

The map and location features require the credentials and platform permissions
documented by their Flutter plugins.

### Migrating the mutable map clustering hook

The import path stays the same. Declare your clustering package in your app's
`pubspec.yaml` and pass the controller constructor and disposal callback to
the hook. If your app imports `flutter_map` directly, declare it as a direct
dependency too and choose a version compatible with your clustering package.

```dart
import 'package:flutter_map_supercluster/flutter_map_supercluster.dart';
import 'package:main_library/extensions/hooks/SuperclusterMutableControllerHooks.dart';

// Inside a HookWidget or HookBuilder:
final controller = useSuperclusterMutableController(
  create: SuperclusterMutableController.new,
  dispose: (controller) => controller.dispose(),
);
```

You can keep passing `keys` to recreate the controller when a key changes.

## License

Original package code is licensed under BSD 3-Clause. See
[Third-party notices](THIRD_PARTY_NOTICES.md) for bundled components and assets.
