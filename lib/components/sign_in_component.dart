import 'package:enpal_assignment/bloc/base_events/sign_in_event.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:material_ui/material_ui.dart' as material_ui;
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:enpal_assignment/helpers/routing_helper.dart';
import 'package:main_library/bloc/base_state/base_state.dart';
import 'package:main_library/bloc/helpers/base_state_helper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as riverpod;
import 'package:enpal_assignment/bloc/sign_in_bloc.dart';
import 'package:enpal_assignment/data/posts/sign_in_model.dart';
import 'package:enpal_assignment/data/responses/sign_in_response.dart';
import 'package:enpal_assignment/di/di.dart';
import 'package:enpal_assignment/di/env.dart';
import 'package:main_library/extensions/string_extensions.dart';
import 'package:enpal_assignment/get_localization/l10S.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:main_library/helpers/snack_bar_helper.dart';
import 'package:enpal_assignment/repositories/account_repository.dart';
import 'package:enpal_assignment/repositories/faked/faked_account_repository.dart';
import 'package:enpal_assignment/repositories/general_repository.dart';
import 'package:main_library/widgets/code_first_progress_dialog.dart';

class _SignInForm extends riverpod.Notifier<SignInModel> {
  @override
  SignInModel build() => SignInModel(email: 'xyz@gmail.com');

  void setEmail(String email) => state = SignInModel(email: email);
}

final _signInFormProvider = riverpod
    .NotifierProvider.autoDispose<_SignInForm, SignInModel>(_SignInForm.new);

class SignInComponent extends HookWidget {
  const SignInComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final generalRepo = useMemoized(() => getIt<GeneralRepository>());
    final bloc = useMemoized(
      () => SignInBloc(
        Env.data.useMockedApi
            ? getIt<FakedAccountRepository>()
            : getIt<AccountRepository>(),
        generalRepo,
      ),
    );

    final pr = useMemoized(
      () =>
          ProgressDialog(context, ProgressDialogType.Normal)
            ..setMessage(L10S.Please_Wait.tr),
    );

    useBlocListener<SignInBloc, BaseState<dynamic>>(bloc, (
      bloc,
      current,
      context,
    ) {
      current.maybeMap(
        loadedSuccessfully: (state) async {
          generalRepo.setLoggedUser(state.data as SignInResponse);
          RoutingHelper.startHomeComponent();
        },
        orElse: () => {BaseStateHelper.bindEitherBaseState(current, pr)},
      );
    });

    final formKey = useMemoized(() => GlobalKey<FormState>());

    return Scaffold(
      appBar: AppBar(title: Text(L10S.SignIn.tr)),
      body: riverpod.ProviderScope(
        overrides: [_signInFormProvider.overrideWith(_SignInForm.new)],
        child: riverpod.Consumer(
          builder: (context, ref, child) {
            final model = ref.watch(_signInFormProvider);
            return SingleChildScrollView(
              child: Stack(
                children: [
                  Container(
                    width: Get.width,
                    height: Get.height,
                    color: Get.theme.colorScheme.surface,
                  ),
                  // Image(
                  //   image: const AssetImage(ImageAssetsHelper.icLoginBg),
                  //   // width: 10 * Get.width / 10,
                  //   height: 55.h, // Get.height / ,
                  //   // fit: BoxFit.contain,
                  // ).paddingAll(DimensionsHelper.paddingMD).centered(),
                  Positioned(
                    bottom: 0.0,
                    top: Get.height / 4,
                    // height: 5.7 * Get.height / 10,
                    width: Get.width,
                    child: Form(
                      key: formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      // child: FittedBox(
                      child: material_ui.Card(
                        // height: 5.7 * Get.height / 10,

                        margin: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(
                              DimensionsHelper.cardRadiusMXLg,
                            ),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              L10S.Welcome_to_owwn_challenge.tr,
                              style: Get.textTheme.headlineSmall?.copyWith(
                                fontFamily: "Aeonik",
                                fontWeight: FontWeight.w500,
                                fontSize: 24,
                              ),
                            ).paddingAll(DimensionsHelper.paddingLg),
                            TextFormField(
                              textAlignVertical: TextAlignVertical.bottom,
                              textInputAction: TextInputAction.next,
                              style: Get.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                // height: 2,
                              ),
                              decoration: InputDecoration(
                                labelText: L10S.Email.tr,
                                // hintText: L10S.Email.tr,
                                // isDense: true, // important line
                                contentPadding: const EdgeInsets.fromLTRB(
                                  0,
                                  0,
                                  0,
                                  16,
                                ),
                              ),
                              initialValue: model.email,
                              onChanged: ref
                                  .read(_signInFormProvider.notifier)
                                  .setEmail,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return L10S.Please_enter_email_address.tr;
                                } else if (!value.isValidEmail()) {
                                  return L10S
                                      .Please_enter_valid_email_address
                                      .tr;
                                }
                                return null;
                              },
                            ).paddingAll(DimensionsHelper.paddingSM),
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: GestureDetector(
                                onTap: () {},
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    L10S.Forgot_your_password.tr,
                                    style: Get.textTheme.titleMedium?.copyWith(
                                      color: Get.textTheme.titleMedium?.color
                                          ?.withValues(
                                            alpha: 0.5607843137254902,
                                          ),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ).paddingOnly(
                              top: DimensionsHelper.paddingMD,
                              bottom: DimensionsHelper.paddingLg,
                              left: DimensionsHelper.paddingMD,
                              right: DimensionsHelper.paddingMD,
                            ),
                            material_ui.FilledButton(
                              child: Text(L10S.SignIn.tr),
                              onPressed: () {
                                if (formKey.currentState?.validate() ?? false) {
                                  FocusScope.of(context).unfocus();
                                  bloc.add(
                                    SignInEventAuth(
                                      ref.read(_signInFormProvider).email,
                                    ),
                                  );
                                }
                              },
                            ).paddingAll(DimensionsHelper.paddingMD),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text: L10S.DoNotHaveAnAccount.tr,
                                style: Get.textTheme.titleMedium?.copyWith(
                                  fontSize: 15,
                                ),
                                children: [
                                  TextSpan(
                                    text: " ${L10S.SignUp.tr}",
                                    style: Get.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () async {
                                        SnackBarHelper.errorSnackBar(
                                          L10S.SignUp.tr,
                                          L10S.notImplementedYet.tr,
                                        );
                                      },
                                  ),
                                  TextSpan(text: "\n ${L10S.OrLoginWith.tr}"),
                                ],
                              ),
                            ).paddingOnly(
                              top: DimensionsHelper.paddingMD,
                              bottom: DimensionsHelper.paddingMD,
                              left: DimensionsHelper.paddingMD,
                              right: DimensionsHelper.paddingMD,
                            ),
                          ],
                        ),
                      ),
                      // ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
