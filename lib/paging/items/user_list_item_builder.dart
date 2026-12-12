import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:enpal_assignment/helpers/routing_helper.dart';
import 'package:enpal_assignment/data/models/user_model.dart';
import 'package:main_library/helpers/dimensions_helper.dart';

class UserListItemBuilder extends HookWidget {
  final UserModel model;

  const UserListItemBuilder({required this.model, super.key});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => RoutingHelper.startUserDetailsComponent(model),
        child: ColoredBox(
          color: Get.theme.cardColor,
          child: LayoutBuilder(
            builder: (context, constraints) => Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: "hero_message_${model.id}",
                      child: Container(
                        width: Get.width / 8.0,
                        height: Get.width / 8.0,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            fit: BoxFit.fitWidth,
                            image: NetworkImage(
                              "https://i.pinimg.com/originals/08/45/81/084581e3155d339376bf1d0e17979dc6.jpg",
                            ),
                          ),
                        ),
                      ),
                    ).paddingAll(DimensionsHelper.paddingSM),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          model.name,
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ).paddingAll(DimensionsHelper.paddingXSM),
                        Text(
                          model.gender.name,
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ).paddingAll(DimensionsHelper.paddingXSM),
                        Text(
                          model.status.name,
                          style: Get.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ).paddingAll(DimensionsHelper.paddingXSM),
                      ],
                    ).paddingOnly(
                      left: DimensionsHelper.paddingMD,
                      right: DimensionsHelper.paddingMD,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
