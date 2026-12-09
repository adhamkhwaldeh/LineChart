import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:main_library/bloc/base_event/base_event.dart';

part 'deep_link_event.freezed.dart';

@freezed
class DeepLinkEvent extends BaseEvent with _$DeepLinkEvent {
  DeepLinkEvent._() : super();

  factory DeepLinkEvent.observeStrings() = DeepLinkEventObserveStrings;

  factory DeepLinkEvent.observeUri() = DeepLinkEventObserveUri;
}
