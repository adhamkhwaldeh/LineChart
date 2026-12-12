import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:getwidget/getwidget.dart';
import 'package:main_library/helpers/dimensions_helper.dart';
import 'package:photo_view/photo_view.dart';
import 'package:get/get.dart';
import 'package:main_library/image_widgets/image_error_widget.dart';
import 'package:velocity_x/velocity_x.dart';

class PhotoViewComponent extends HookWidget {
  final String url;
  final String heroTag;
  const PhotoViewComponent({super.key, 
    required this.url,
    required this.heroTag,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Hero(
              tag: heroTag,
              child: PhotoView(
                imageProvider: NetworkImage(url),
                loadingBuilder: (context, event) => const CircularProgressIndicator(),
                errorBuilder: (context, error, stackTrace) =>
                    const ImageErrorWidget(),
              ).centered(),
            ).positioned(isFilled: true),
            GFIconButton(
              icon: const Icon(Icons.close),
              shape: GFIconButtonShape.circle,
              type: GFButtonType.solid,
              color: GFColors.PRIMARY,
              onPressed: () => Get.back(),
            ).p(DimensionsHelper.paddingMD).positioned(right: 0),
          ],
        ).wFull(context).hFull(context),
      ),
    );
  }
}
