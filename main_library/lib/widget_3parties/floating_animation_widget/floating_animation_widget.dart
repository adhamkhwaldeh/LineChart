import 'package:animations/animations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get/get.dart';

class FloatingAnimationWidget extends HookWidget {
  static final fabKey = UniqueKey();

  static const double _mobileFabDimension = 56;

  final bool extended;

  final Widget page;

  final String tooltip;

  final IconData icon;

  const FloatingAnimationWidget({
    super.key,
    this.extended = false,
    this.icon = Icons.add,
    this.tooltip = "",
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Get.theme;
    const circleFabBorder = CircleBorder();
    // final onMailView = true;
    // final tooltip = onMailView ? 'Reply' : 'Compose';

    return OpenContainer(
      openBuilder: (context, closedContainer) {
        return page; // ComposePage();
      },
      openColor: theme.cardColor,
      onClosed: (success) {
        // Provider.of<EmailStore>(
        //   context,
        //   listen: false,
        // ).onCompose = false;
      },
      closedShape: circleFabBorder,
      closedColor: theme.colorScheme.secondary,
      closedElevation: 6,
      closedBuilder: (context, openContainer) {
        return Tooltip(
          message: tooltip,
          child: InkWell(
            customBorder: circleFabBorder,
            onTap: () {
              // Provider.of<EmailStore>(
              //   context,
              //   listen: false,
              // ).onCompose = true;
              openContainer();
            },
            child: SizedBox(
              height: _mobileFabDimension,
              width: _mobileFabDimension,
              child: Center(
                child: _FadeThroughTransitionSwitcher(
                  fillColor: Colors.transparent,
                  child: Icon(
                    icon,
                    key: fabKey,
                    color: Colors.white,
                  ),
                  // onMailView
                  //     ? Icon(
                  //         Icons.reply_all,
                  //         key: fabKey,
                  //         color: Colors.black,
                  //       )
                  //     : const Icon(
                  //         Icons.create,
                  //         color: Colors.black,
                  //       ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FadeThroughTransitionSwitcher extends StatelessWidget {
  const _FadeThroughTransitionSwitcher({
    required this.fillColor,
    required this.child,
  });
  // : assert(fillColor != null),
  //       assert(child != null);

  final Widget child;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return PageTransitionSwitcher(
      transitionBuilder: (child, animation, secondaryAnimation) {
        return FadeThroughTransition(
          fillColor: fillColor,
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          child: child,
        );
      },
      child: child,
    );
  }
}
