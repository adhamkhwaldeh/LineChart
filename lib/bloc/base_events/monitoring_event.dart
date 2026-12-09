import 'package:enpal_assignment/data/models/monitoring_filter_model.dart';
import 'package:enpal_assignment/data/models/monitoring_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:main_library/bloc/base_event/base_event.dart';
import 'package:main_library/bloc/base_event/base_event_crud.dart';

part 'monitoring_event.freezed.dart';

@freezed
sealed class MonitoringEvent extends BaseEvent with _$MonitoringEvent {
  MonitoringEvent._() : super();

  factory MonitoringEvent.loadMonitoring(MonitoringFilterModel filter) =
      MonitoringEventLoadMonitoring;

  factory MonitoringEvent.pollingForMonitoring(MonitoringFilterModel filter) =
      MonitoringEventPollingForMonitoring;

  factory MonitoringEvent.loadRemoteMonitoringOnly(
      MonitoringFilterModel filter) = MonitoringEventLoadRemoteMonitoringOnly;
}
