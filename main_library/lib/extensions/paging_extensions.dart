import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

extension PagingControllerExtension<T> on PagingController<int, T> {
  void appendPage(List<T> newItems, int pageKey) {
    value = value.copyWith(
      pages: [...?value.pages, newItems],
      keys: [...?value.keys, pageKey],
      hasNextPage: true,
    );
  }

  void appendLastPage(List<T> newItems, int pageKey) {
    value = value.copyWith(
      pages: [...?value.pages, newItems],
      keys: [...?value.keys, pageKey],
      hasNextPage: false,
    );
  }
}
