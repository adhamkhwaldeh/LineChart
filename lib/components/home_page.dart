import 'package:enpal_assignment/bloc/base_events/monitoring_event.dart';
import 'package:enpal_assignment/bloc/monitoring_bloc.dart';
import 'package:enpal_assignment/components/line_graph_widget.dart';
import 'package:enpal_assignment/data/enums/monitoring_type_enum.dart';
import 'package:enpal_assignment/data/models/monitoring_filter_model.dart';
import 'package:enpal_assignment/data/models/monitoring_model.dart';
import 'package:enpal_assignment/di/di.dart';
import 'package:enpal_assignment/dialogs/change_language_dialog.dart';
import 'package:enpal_assignment/get_localization/base_l10s.dart';
import 'package:enpal_assignment/helpers/routing_helper.dart';
import 'package:main_library/base/status_bar_hook.dart';
import 'package:main_library/helpers/date_helper.dart';
import 'package:enpal_assignment/repositories/cache_repository.dart';
import 'package:enpal_assignment/repositories/general_repository.dart';
import 'package:enpal_assignment/repositories/monitoring_repository.dart';
import 'package:main_library/widgets/date_time_filter.dart';
import 'package:enpal_assignment/widgets/state_widgets/internal_server_error_layout.dart';
import 'package:enpal_assignment/widgets/state_widgets/no_data_layout.dart';
import 'package:enpal_assignment/widgets/state_widgets/no_internet_connection_layout.dart';
import 'package:enpal_assignment/widgets/state_widgets/not_authorized_layout.dart';
import 'package:material_hooks/material_hooks.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart' hide useTabController;
import 'package:get_x_master/get_x_master.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/widget_extensions/widget_extensions.dart';

class HomePage extends HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    useStatusBarColor(Get.theme.primaryColor);
    final theme = Theme.of(context);
    final tabController = useTabController(initialLength: 3);

    // To save current language and theme
    var generalRepository = useMemoized(() => getIt<GeneralRepository>());

    // We are not using dependencies for Bloc to avoid creating shared same state and instance within  different screens
    final bloc = useMemoized(
      () => MonitoringBloc(
        // UnitTestHelper.isUnitTest()
        //     ? getIt<MonitoringMockedRepository>()
        //     :
        getIt<MonitoringRepository>(),
        getIt<CacheRepository>(),
      ),
    );

    // I'm just persisting the criteria for filtration
    // While we have limited options for filtration I'm just using useState
    // For more complex scenarios I would love to user ChangeNotifier provider with HookConsumerWidget (rely on riverpod)
    var monitoringFilter = useState(
      MonitoringFilterModel(
        0,
        20,
        "",
        date: DateHelper.getDateOnly(DateTime.now())!,
        type: MonitoringTypeEnum.solar,
        isKiloWall: false,
        forceUpdate: false,
      ),
    );

    // This function is being called first time and upon updating monitoringFilter
    useEffect(() {
      bloc.add(MonitoringEventLoadMonitoring(monitoringFilter.value));
      return null;
    }, [monitoringFilter.value]);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(
            theme.brightness == Brightness.dark
                ? Icons.light_mode
                : Icons.dark_mode,
          ),
          onPressed: () {
            final useDarkTheme = theme.brightness == Brightness.light;
            generalRepository.setDarkTheme(useDarkTheme);
            Get.changeThemeMode(
              useDarkTheme ? ThemeMode.dark : ThemeMode.light,
            );
          },
        ),
        title: Text(BaseL10S.testApp.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              RoutingHelper.startSplashComponent();
            },
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              Get.defaultDialog(
                title: BaseL10S.changeLanguage.tr,
                content: ChangeLanguageDialog(
                  onLocaleChange: (localeCode) {
                    generalRepository.settLocaleCode(localeCode);
                    Get.updateLocale(Locale(localeCode));
                    // Phoenix.rebirth(context);
                  },
                ),
                backgroundColor: theme.cardColor,
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              bloc.add(
                MonitoringEventLoadMonitoring(
                  monitoringFilter.value.copyWith(forceUpdate: true),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          ColoredBox(
            color: theme.primaryColor,
            child: TabBar(
              controller: tabController,
              // I've stopped the scroll here because the inner graph already has horizontal scroll
              physics: const NeverScrollableScrollPhysics(),
              // labelColor: Colors.black,
              // unselectedLabelColor: Colors.black,
              isScrollable: false,
              indicatorColor: theme.colorScheme.secondary,
              indicatorSize: TabBarIndicatorSize.label,
              onTap: (index) {
                tabController.animateTo(index);
                monitoringFilter.value = monitoringFilter.value.copyWith(
                  type: MonitoringTypeEnum.values[index],
                );
              },
              tabs: [
                Tab(text: BaseL10S.solar.tr),
                Tab(text: BaseL10S.house.tr),
                Tab(text: BaseL10S.battery.tr),
              ],
            ),
          ),
          Material(
            color: theme.cardColor,
            child: Row(
              children: [
                DateTimeFilter(
                  dateTime: monitoringFilter.value.date,
                  onChanged: (value) {
                    monitoringFilter.value = monitoringFilter.value.copyWith(
                      date: DateHelper.getDateOnly(value!)!,
                    );
                  },
                ).expand(),
                Flexible(
                  child: SwitchListTile.adaptive(
                    title: Text(
                      BaseL10S.kiloWatt.tr,
                      style: theme.textTheme.labelMedium,
                    ),
                    value: monitoringFilter.value.isKiloWall,
                    onChanged: (value) {
                      monitoringFilter.value = monitoringFilter.value.copyWith(
                        isKiloWall: value,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ColoredBox(
              color: theme.cardColor,
              child: BlocBuilder<MonitoringBloc, BaseState<MonitoringModel>>(
                bloc: bloc,
                builder: (context, state) {
                  return state.maybeWhen(
                    loading: () {
                      return const CircularProgressIndicator.adaptive()
                          .centered();
                    },
                    noDataFound: () {
                      return const NoDataLayout().centered();
                    },
                    noInternetConnection: () {
                      return NotInternetConnectionLayout(
                        reTry: () {
                          bloc.add(
                            MonitoringEventLoadMonitoring(
                              monitoringFilter.value,
                            ),
                          );
                        },
                      ).centered();
                    },
                    internalServerError: (String error) {
                      return const InternalServerErrorLayout();
                    },
                    failure: (String error) {
                      return const InternalServerErrorLayout();
                    },
                    notAuthorize: (String error) {
                      return NotAuthorizedLayout(
                        requestAuthorization: () {
                          bloc.add(
                            MonitoringEventLoadMonitoring(
                              monitoringFilter.value,
                            ),
                          );
                        },
                      );
                    },
                    listLoadedSuccessfully:
                        (data, pageSize, page, total, lastPage) {
                          return LineGraphWidget(
                            bloc: bloc,
                            data: data,
                            monitoringFilter: monitoringFilter.value,
                          );
                        },
                    orElse: () {
                      return Container();
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ).safeArea(top: false),

      /*
      body: Scaffold(
        appBar: TabBar(
          controller: tabController,
          physics: const NeverScrollableScrollPhysics(),
          labelColor: Colors.black,
          unselectedLabelColor: Colors.black,
          isScrollable: false,
          indicatorColor: theme.colorScheme.secondary,
          indicatorSize: TabBarIndicatorSize.label,
          onTap: (index) {
            tabController.animateTo(index);
          },
          tabs: [
            Tab(text: BaseL10S.inbox.tr),
            Tab(text: BaseL10S.messages.tr),
          ],
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: tabController,
          children: const [
            MetricsPage(MonitoringTypeEnum.solar),
            MetricsPage(MonitoringTypeEnum.house),
            MetricsPage(MonitoringTypeEnum.battery),
          ],
        ),
      ),
      */
    );
  }
}
