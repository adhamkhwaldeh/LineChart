import 'package:material_ui/material_ui.dart';

class StatesNotAuthorizedWidget extends StatelessWidget {
  final String errorInfo;
  final VoidCallback? onRequestAuthorization;

  const StatesNotAuthorizedWidget({
    super.key,
    this.errorInfo = '出错了!',
    required this.onRequestAuthorization,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Center(
        child: GestureDetector(
          onTap: onRequestAuthorization,
          child: Text(errorInfo),
        ),
      ),
    );
  }
}
