import 'package:material_ui/material_ui.dart';

/// Use CheckboxListTile as part of Form
class CheckboxListTileFormField extends FormField<bool> {
  CheckboxListTileFormField({
    super.key,
    required Widget title,
    BuildContext? context,
    required FormFieldSetter<bool> super.onSaved,
    required FormFieldValidator<bool> super.validator,
    void Function(bool?)? onCheckBoxChanged,
    bool super.initialValue = false,
    AutovalidateMode autovalidate = AutovalidateMode.always,
    bool enabled = true,
    bool dense = false,
    Color? errorColor,
    Color? activeColor,
    Color? checkColor,
    ListTileControlAffinity controlAffinity = ListTileControlAffinity.leading,
    Widget? secondary,
    required EdgeInsetsGeometry contentPadding,
  }) : super(
          autovalidateMode: autovalidate,
          builder: (FormFieldState<bool> state) {
            errorColor ??= (context == null
                ? Colors.red
                : Theme.of(context).colorScheme.error);

            return CheckboxListTile(
              title: title,
              dense: dense,
              activeColor: activeColor,
              checkColor: checkColor,
              value: state.value,
              // onChanged: enabled ? state.didChange : null,
              onChanged: enabled
                  ? (p0) {
                      state.didChange.call(p0);
                      onCheckBoxChanged?.call(p0);
                    }
                  : null,

              subtitle: state.hasError
                  ? Text(
                      state.errorText ?? "",
                      style: TextStyle(color: errorColor),
                    )
                  : null,
              controlAffinity: controlAffinity,
              secondary: secondary,
              contentPadding: contentPadding,
            );
          },
        );
}
