import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:enpal_assignment/di/di.dart';
import 'package:enpal_assignment/di/env.dart';
import 'package:enpal_assignment/get_localization/base_l10s.dart';
import 'package:enpal_assignment/paging/items/user_list_item_builder.dart';
import 'package:enpal_assignment/paging/paging_options.dart';
import 'package:enpal_assignment/repositories/faked/faked_user_repository.dart';
import 'package:enpal_assignment/repositories/user_repository.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';
import 'package:main_library/list_builder/shimmer_list_builder.dart';
import 'package:main_library/paging/widget_paginate_exception/empty_list_indicator.dart';
import 'package:main_library/paging/widget_paginate_exception/no_more_data_widget.dart';
import 'package:main_library/widget_extensions/widget_extensions.dart';

class HomeComponent extends HookWidget {
  const HomeComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = useMemoized(
      () => Env.data.useMockedApi
          ? getIt<FakedUserRepository>()
          : getIt<UserRepository>(),
    );
    final paging = useState(PagingState<int, UserModel>());

    Future<void> fetchNextPage() async {
      final current = paging.value;
      if (current.isLoading || !current.hasNextPage) return;

      final pageKey = current.nextIntPageKey;
      final loading = current.copyWith(isLoading: true, error: null);
      paging.value = loading;

      try {
        final result = await repository.pageList(
          BaseEventCRUDLoadPagingList<UserModel, BaseFilterModel>(
            BaseFilterModel.initial(
              page: pageKey,
              pageSize: PagingOptions.pagingSizeSmall,
            ),
          ),
        );

        // A refresh replaces the loading state and invalidates this result.
        if (!context.mounted || !identical(paging.value, loading)) return;

        paging.value = switch (result) {
          BaseStateListLoadedSuccessfully<UserModel>(
            :final data,
            :final lastPage
          ) =>
            loading.copyWith(
              pages: [...current.pages, data],
              keys: [...current.keys, pageKey],
              hasNextPage: !lastPage && data.isNotEmpty,
              isLoading: false,
            ),
          BaseStateNoDataFound<UserModel>() =>
            loading.copyWith(hasNextPage: false, isLoading: false),
          _ => loading.copyWith(error: result, isLoading: false),
        };
      } catch (error) {
        if (context.mounted && identical(paging.value, loading)) {
          paging.value = loading.copyWith(error: error, isLoading: false);
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(BaseL10S.home.tr),
      ),
      body: RefreshIndicator(
        onRefresh: () {
          paging.value = paging.value.reset();
          return fetchNextPage();
        },
        child: PagedListView<int, UserModel>.separated(
          state: paging.value,
          fetchNextPage: fetchNextPage,
          physics: const AlwaysScrollableScrollPhysics(),
          builderDelegate: PagedChildBuilderDelegate<UserModel>(
            itemBuilder: (context, model, index) => UserListItemBuilder(
              model: model,
            ),
            noItemsFoundIndicatorBuilder: (context) =>
                const EmptyListIndicator(),
            firstPageProgressIndicatorBuilder: (context) => ShimmerListBuilder(
              UserListItemBuilder(
                model: UserModel(),
              ),
              PagingOptions.shimmerPlaceHolderSize,
            ),
            newPageProgressIndicatorBuilder: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
            noMoreItemsIndicatorBuilder: (context) => const NoMoreDataWidget(),
          ),
          padding: const EdgeInsets.all(16),
          separatorBuilder: (context, index) => Divider(
            // thickness: 2,
            height:
                Get.theme.inputDecorationTheme.enabledBorder?.borderSide.width,
            color:
                Get.theme.inputDecorationTheme.enabledBorder?.borderSide.color,
          ),
        ),
      ).safeArea(top: false),
    );
  }
}
