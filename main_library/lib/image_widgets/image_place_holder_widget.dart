import 'package:material_ui/material_ui.dart';
import 'package:velocity_x/velocity_x.dart';

class ImagePlaceHolderWidget extends StatelessWidget {
  const ImagePlaceHolderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator().wFull(context).p2();
  }
}
