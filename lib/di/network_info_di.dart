import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:injectable/injectable.dart';
import 'package:main_library/api_services/connectivity/connectivity_request_retry.dart';

@module
abstract class NetworkInfoDi {
  // @lazySingleton
  // DataConnectionChecker get dataConnectionChecker => DataConnectionChecker();

  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @LazySingleton()
  ConnectivityRequestRetry retryConnection(Connectivity connectivity) {
    return ConnectivityRequestRetry(
      connectivity: connectivity,
    );
  }
}
