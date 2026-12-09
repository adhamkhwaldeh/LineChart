// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fetch_location_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(fetchLocation)
const fetchLocationProvider = FetchLocationProvider._();

final class FetchLocationProvider
    extends
        $FunctionalProvider<
          AsyncValue<LocationData?>,
          LocationData?,
          FutureOr<LocationData?>
        >
    with $FutureModifier<LocationData?>, $FutureProvider<LocationData?> {
  const FetchLocationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fetchLocationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fetchLocationHash();

  @$internal
  @override
  $FutureProviderElement<LocationData?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LocationData?> create(Ref ref) {
    return fetchLocation(ref);
  }
}

String _$fetchLocationHash() => r'90a47ff5a58127d6808f39590e72eb55f6dcf705';
