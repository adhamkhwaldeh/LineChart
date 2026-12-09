import 'package:enpal_assignment/data/models/monitoring_filter_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:main_library/bloc/base_event/base_event.dart';

part 'sign_in_event.freezed.dart';

@freezed
sealed class SignInEvent extends BaseEvent with _$SignInEvent {
  SignInEvent._() : super();

  factory SignInEvent.auth(String email) = SignInEventAuth;

  factory SignInEvent.refresh(String refresh_token) = SignInEventRefresh;
}
