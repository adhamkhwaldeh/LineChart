import 'package:flutter_hooks/flutter_hooks.dart';

/// Creates a mutable map clustering controller and disposes it when the widget
/// unmounts or [keys] change.
T useSuperclusterMutableController<T extends Object>({
  required T Function() create,
  required void Function(T) dispose,
  List<Object?>? keys,
}) {
  final controller = useMemoized(create, keys ?? const []);
  useEffect(() {
    return () => dispose(controller);
  }, [controller]);
  return controller;
}
