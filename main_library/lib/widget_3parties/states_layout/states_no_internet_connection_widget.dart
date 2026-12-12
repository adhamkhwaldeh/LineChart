import 'package:material_ui/material_ui.dart';

class StatesNoInternetConnectionWidget extends StatelessWidget {
  final String errorInfo;
  final VoidCallback? onError;

  const StatesNoInternetConnectionWidget(
      {super.key, this.errorInfo = '出错了!', required this.onError});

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
