import 'package:material_ui/material_ui.dart';

class StatesLoadingLayout extends StatelessWidget {
  const StatesLoadingLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 40,
        height: 40,
        child: CircularProgressIndicator(),
      ),
    );
  }
}
