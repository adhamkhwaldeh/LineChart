import 'package:animations/animations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

extension WidgetAnimationExtensions on Widget {
  Widget containerTransition({required Widget page}) => _OpenContainerWrapper(
        transitionType: ContainerTransitionType.fadeThrough,
        closedBuilder: (BuildContext _, VoidCallback openContainer) {
          return _InkWellOverlay(
            openContainer: openContainer,
            width: Get.width,
            height: Get.height,
            child: this,
          );
        },
        onClosed: (data) {},
        page: page,
      );
}

class _OpenContainerWrapper extends StatelessWidget {
  final CloseContainerBuilder closedBuilder;
  final ContainerTransitionType transitionType;
  final ClosedCallback<bool?>? onClosed;
  final Widget page;

  const _OpenContainerWrapper({
    required this.closedBuilder,
    required this.transitionType,
    this.onClosed,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return OpenContainer<bool>(
      transitionType: transitionType,
      openBuilder: (BuildContext context, VoidCallback _) {
        return page;
      },
      onClosed: onClosed,
      tappable: false,
      openShape: const ContinuousRectangleBorder(side: BorderSide.none),
      closedBuilder: closedBuilder,
      closedShape: const ContinuousRectangleBorder(side: BorderSide.none),
      closedElevation: 0,
      openElevation: 0,
      closedColor: Colors.transparent,
      openColor: Colors.transparent,
      useRootNavigator: true,
    );
  }
}

class _InkWellOverlay extends StatelessWidget {
  const _InkWellOverlay({
    required this.openContainer,
    required this.width,
    required this.height,
    required this.child,
  });

  final VoidCallback openContainer;
  final double width;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: InkWell(
        onTap: openContainer,
        child: child,
      ),
    );
  }
}
