import 'package:material_ui/material_ui.dart';
import 'package:velocity_x/velocity_x.dart';

class StatesLoadingLayout extends StatelessWidget {
  const StatesLoadingLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 40,
      height: 40,
      child: CircularProgressIndicator(),
    ).centered();
  }
}
