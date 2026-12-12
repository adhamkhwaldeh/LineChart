import 'package:material_ui/material_ui.dart';

class StatesEmptyWidget extends StatelessWidget {
  const StatesEmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.expand(
      child: Center(
        child: Text('-暂无数据-'),
      ),
    );
  }
}
