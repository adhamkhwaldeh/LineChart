import 'package:enpal_assignment/components/splash_component.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:enpal_assignment/components/home_component.dart';
import 'package:enpal_assignment/components/sign_in_component.dart';
import 'package:enpal_assignment/components/user_details_component.dart';
import 'package:enpal_assignment/data/models/user_model.dart';

class RoutingHelper {

  static void startHomeComponent() => Get.offAll(
        () => HomeComponent(),
      );

  static void startSignInComponent() => Get.to(
        () => const SignInComponent(),
      );

  static void startSplashComponent() => Get.to(
        () => SplashComponent(),
  );
  static void startUserDetailsComponent(UserModel user) => Get.to(
        () => UserDetailsComponent(user),
      );
}
