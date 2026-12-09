extension ObjectExtension on Object? {
  Map<T, V> mapFromObject<T, V>() {
    if (this == null) {
      return {};
    }
    if (this is Map<String, dynamic>) {
      return Map<T, V>.from(this as Map<String, dynamic>);
    }
    if (this is Map<Object?, Object?>) {
      // return Map<T, V>.from(this as Map<Object?, Object?>
      //     // Map<String, dynamic>.from(),
      //     );
      return Map<T, V>.from(
          Map<String, dynamic>.from(this as Map<Object?, Object?>));
    }

    return {};
    // return this == null ? {} : Map<T, V>.from(this as Map<String, dynamic>);
  }
}

// class ObjectExtension {
//   //<T, V> {
//   static Map<T, V> mapFromObject<T, V>(Object? data) {
//     return Map<T, V>.from(data as Map<Object?, Object?>);
//     // return Future.delayed(const Duration(seconds: 1), () => true);
//   }
// }
