import 'package:material_ui/material_ui.dart';

/// Use Icon as checkbox
class CheckboxIconFormField extends FormField<bool> {
  CheckboxIconFormField({
    super.key,
    BuildContext? context,
    super.onSaved,
    bool super.initialValue = false,
    AutovalidateMode autovalidate = AutovalidateMode.always,
    bool enabled = true,
    IconData trueIcon = Icons.check,
    IconData falseIcon = Icons.check_box_outline_blank,
    required Color trueIconColor,
    required Color falseIconColor,
    required Color disabledColor,
    double padding = 24.0,
    required double iconSize,
  }) : super(
          autovalidateMode: autovalidate,
          builder: (FormFieldState<bool> state) {
            trueIconColor; //?? Get.theme.accentIconTheme.color;1234

            return Padding(
                padding: EdgeInsets.all(padding),
                child: state.value ?? false
                    ? _createTappableIcon(state, enabled, trueIcon,
                        trueIconColor, disabledColor, iconSize)
                    : _createTappableIcon(state, enabled, falseIcon,
                        falseIconColor, disabledColor, iconSize));
          },
        );

  static Widget _createTappableIcon(FormFieldState<bool?> state, bool enabled,
      IconData icon, Color iconColor, Color disabledColor, double iconSize) {
    return IconButton(
      onPressed: enabled
          ? () {
              state.didChange(!(state.value ?? false));
            }
          : null,
      icon: Icon(icon,
          color: enabled ? iconColor : disabledColor, size: iconSize),
    );
  }
}
