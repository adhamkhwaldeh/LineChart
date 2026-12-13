/// Lazily transforms each element with its zero-based index.
Iterable<R> mapIterableIndexed<T, R>(
  Iterable<T> elements,
  R Function(T element, int index) transform,
) sync* {
  for (final (index, element) in elements.indexed) {
    yield transform(element, index);
  }
}

/// Indexed transformations for iterables.
extension IterableExtensions<T> on Iterable<T> {
  /// Lazily transforms each element with its zero-based index.
  Iterable<R> mapIndexed<R>(R Function(T element, int index) transform) =>
      mapIterableIndexed(this, transform);
}
