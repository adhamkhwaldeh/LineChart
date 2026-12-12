import 'package:material_ui/material_ui.dart';

class ImagePlaceHolderWidget extends StatelessWidget {
  const ImagePlaceHolderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        child: const CircularProgressIndicator(),
      ),
    );
  }
}
