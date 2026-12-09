import 'package:enpal_assignment/bloc/base_events/monitoring_event.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:enpal_assignment/bloc/monitoring_bloc.dart';
import 'package:enpal_assignment/data/models/monitoring_model.dart';
import 'package:bloc_test/bloc_test.dart';

class MonitoringMockedBloc
    extends MockBloc<MonitoringEvent, BaseState<MonitoringModel>>
    implements MonitoringBloc {}