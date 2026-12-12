import 'package:get_x_master/get_x_master.dart';

class StatesErrorWidget extends StatelessWidget {
  final String? errorInfo;
  final VoidCallback? onError;

  const StatesErrorWidget({
    super.key,
    this.errorInfo = '出错了!',
    required this.onError,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onError,
      child: Text(errorInfo ?? '出错了!',style: Get.textTheme.headlineSmall),
    ).centered();
  }
}
