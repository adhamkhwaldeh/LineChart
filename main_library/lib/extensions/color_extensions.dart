import 'package:material_ui/material_ui.dart';

extension ColorExtension on Color {
  Color contrastColor() {
    return computeLuminance() > 0.5 ? Colors.black : Colors.white;
  }
}
