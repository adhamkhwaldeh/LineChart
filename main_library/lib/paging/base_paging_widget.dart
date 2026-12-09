import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:main_library/bloc/base/base_crud_bloc.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';
import 'package:main_library/data/model/base_model.dart';
import 'package:main_library/extensions/paging_extensions.dart';
import 'package:main_library/list_builder/shimmer_list_builder.dart';
import 'package:main_library/paging/paging_layout_type_enum.dart';
import 'package:main_library/paging/paging_options.dart';
import 'package:main_library/paging/widget_paginate_exception/empty_list_indicator.dart';
import 'package:main_library/paging/widget_paginate_exception/error_indicator.dart';
import 'package:main_library/paging/widget_paginate_exception/gradient_container.dart';
import 'package:main_library/paging/widget_paginate_exception/no_more_data_widget.dart';
import 'package:main_library/widgets/separator_widget.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:get/get.dart';
import 'dart:math';

class BasePagingWidget<
  TKeyId,
  T extends BaseModel<TKeyId>,
  V extends BaseFilterModel,
  B extends BaseCRUDBloc<TKeyId, T, V>
>
    extends HookWidget {
  final B bloc;

  final Widget Function({required T model, required int index}) getItemBuilder;

  final Widget Function() getItemForShimmer;

  final void Function({required int pageKey}) loadPage;

  final void Function({required PagingController<int, T> pagingController})?
  delegatedPagingController;

  final PagingLayoutTypeEnum pagingLayoutType;

  final ValueNotifier<bool>? isHeaderExpanded;

  const BasePagingWidget({
    required this.bloc,
    required this.getItemBuilder,
    required this.getItemForShimmer,
    required this.loadPage,
    this.pagingLayoutType = PagingLayoutTypeEnum.listing,
    this.delegatedPagingController,
    this.isHeaderExpanded = null,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final PagingController<int, T> pagingController = useMemoized(
      () => PagingController<int, T>(
        getNextPageKey: (state) {
          if (state.keys?.isEmpty ?? true) return PagingOptions.offset;
          if ((state.pages?.isNotEmpty ?? false) && (state.pages!.last.isEmpty))
            return null;
          return PagingOptions.nextPage(state.keys!.last);
        },
        fetchPage: (pageKey) async {
          final future = bloc.stream.firstWhere((state) {
            if (state is BaseStateListLoadedSuccessfully<T>) {
              return state.page == pageKey;
            }
            return state is BaseStateFailure ||
                state is BaseStateNoInternetConnection ||
                state is BaseStateInternalServerError ||
                state is BaseStateNotAuthorize;
          });

          loadPage(pageKey: pageKey);

          try {
            final state = await future;

            if (state is BaseStateListLoadedSuccessfully<T>) {
              return state.data;
            } else {
              throw state;
            }
          } catch (error) {
            rethrow;
          }
        },
      ),
    );

    useEffect(() {
      delegatedPagingController?.call(pagingController: pagingController);
      return null;
    }, [pagingController]);

    delegatedPagingController?.call(pagingController: pagingController);

    return RefreshIndicator(
      onRefresh: () => Future(() => pagingController.refresh()),
      child: BlocProvider(
        create: (context) => bloc,
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              // VxDivider(type: VxDividerType.horizontal, color: Colors.black12),
              GradientContainer(
                child: PagingListener(
                  controller: pagingController,
                  builder: (context, state, fetchNextPage) =>
                      switch (pagingLayoutType) {
                        PagingLayoutTypeEnum.listing => PagedListView.separated(
                          state: state,
                          fetchNextPage: fetchNextPage,
                          addAutomaticKeepAlives: true,
                          //controller: pagingController,
                          builderDelegate: PagedChildBuilderDelegate<T>(
                            //Load the item
                            itemBuilder: (context, model, index) {
                              return getItemBuilder(model: model, index: index);
                            },
                            firstPageProgressIndicatorBuilder: (context) {
                              return ShimmerListBuilder(
                                getItemForShimmer(),
                                PagingOptions.shimmerPlaceHolderSize,
                              );
                            },
                            newPageProgressIndicatorBuilder: (context) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                            noMoreItemsIndicatorBuilder: (context) {
                              return const NoMoreDataWidget();
                            },
                            //No Item found widget
                            noItemsFoundIndicatorBuilder: (context) {
                              return const EmptyListIndicator();
                            },
                            //Handle the exception
                            firstPageErrorIndicatorBuilder: (context) {
                              // var error = pagingController.error;
                              return ErrorIndicator(
                                error: pagingController.value.error,
                                onTryAgain: () => pagingController.refresh(),
                              );
                            },
                            //Error
                            newPageErrorIndicatorBuilder: (context) {
                              // var error = pagingController.error;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                          ),
                          padding: const EdgeInsets.all(16),
                          separatorBuilder: (context, index) => divider,
                        ),
                        PagingLayoutTypeEnum.grid => PagedGridView(
                          addAutomaticKeepAlives: true,
                          state: state,
                          fetchNextPage: fetchNextPage,
                          builderDelegate: PagedChildBuilderDelegate<T>(
                            //Load the item
                            itemBuilder: (context, model, index) {
                              return getItemBuilder(model: model, index: index);
                            },
                            firstPageProgressIndicatorBuilder: (context) {
                              return ShimmerListBuilder(
                                getItemForShimmer(),
                                PagingOptions.shimmerPlaceHolderSize,
                              );
                            },
                            newPageProgressIndicatorBuilder: (context) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                            noMoreItemsIndicatorBuilder: (context) {
                              return const NoMoreDataWidget();
                            },
                            //No Item found widget
                            noItemsFoundIndicatorBuilder: (context) {
                              return const EmptyListIndicator();
                            },
                            //Handle the exception
                            firstPageErrorIndicatorBuilder: (context) {
                              // var error = pagingController.error;
                              return ErrorIndicator(
                                error: pagingController.value.error,
                                onTryAgain: () => pagingController.refresh(),
                              );
                            },
                            //Error
                            newPageErrorIndicatorBuilder: (context) {
                              // var error = pagingController.error;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                          ),
                          padding: const EdgeInsets.all(16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: 100 / 150,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                crossAxisCount: 3,
                              ),
                        ),
                        PagingLayoutTypeEnum.masonry =>
                          PagedMasonryGridView.extent(
                            addAutomaticKeepAlives: true,
                            state: state,
                            fetchNextPage: fetchNextPage,
                            builderDelegate: PagedChildBuilderDelegate<T>(
                              //Load the item
                              itemBuilder: (context, model, index) {
                                return getItemBuilder(
                                  model: model,
                                  index: index,
                                );
                              },
                              firstPageProgressIndicatorBuilder: (context) {
                                return ShimmerListBuilder(
                                  getItemForShimmer(),
                                  PagingOptions.shimmerPlaceHolderSize,
                                );
                              },
                              newPageProgressIndicatorBuilder: (context) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                              noMoreItemsIndicatorBuilder: (context) {
                                return const NoMoreDataWidget();
                              },
                              //No Item found widget
                              noItemsFoundIndicatorBuilder: (context) {
                                return const EmptyListIndicator();
                              },
                              //Handle the exception
                              firstPageErrorIndicatorBuilder: (context) {
                                // var error = pagingController.error;
                                return ErrorIndicator(
                                  error: pagingController.value.error,
                                  onTryAgain: () => pagingController.refresh(),
                                );
                              },
                              //Error
                              newPageErrorIndicatorBuilder: (context) {
                                // var error = pagingController.error;
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                            ),
                            padding: const EdgeInsets.all(16),

                            // crossAxisCount: 2,
                            maxCrossAxisExtent: Get.width / 2.0,
                          ),
                      },
                ),
              ).expand(),
              BlocBuilder<B, BaseState<T>>(
                bloc: bloc,
                builder: (context, state) {
                  return Row(
                    children: [
                      Text(
                        "Total: ",
                        style: Get.textTheme.labelMedium,
                      ).expand(),

                      if (isHeaderExpanded != null)
                        Icon(
                          isHeaderExpanded!.value
                              ? Icons.expand_more
                              : Icons.expand_less,
                          color: Get.theme.primaryColor,
                        ).onTap(() {
                          isHeaderExpanded?.value = !isHeaderExpanded!.value;
                        }).expand(),

                      Text(
                        (state is BaseStateListLoadedSuccessfully<T>)
                            ? '${min(state.page * state.pageSize, state.total)} / ${state.total}'
                            : '',
                        style: Get.textTheme.labelMedium,
                        textAlign: TextAlign.end,
                      ).expand(),
                    ],
                  ).paddingAll(DimensionsHelper.paddingSM);
                },
              ),
              VxDivider(type: VxDividerType.horizontal, color: Colors.black12),
            ],
          ),
        ),
      ),
    );
  }
}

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
