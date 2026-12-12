import 'package:material_ui/material_ui.dart';

class StatesInternalServerErrorWidget extends StatelessWidget {
  final String errorInfo;
  final VoidCallback? onError;

  const StatesInternalServerErrorWidget({
    super.key,
    this.errorInfo = '出错了!',
    required this.onError,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Center(
        child: GestureDetector(
          onTap: onError,
          child: Text(errorInfo),
        ),
      ),
    );
  }
}
