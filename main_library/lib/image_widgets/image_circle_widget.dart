import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:main_library/image_widgets/image_error_widget.dart';
import 'package:main_library/image_widgets/image_place_holder_widget.dart';
import 'package:velocity_x/velocity_x.dart';

class ImageCircleWidget extends StatelessWidget {
  final String imageUrl;
  final double radius;

  const ImageCircleWidget({
    required this.imageUrl,
    this.radius = 30,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.transparent,
      child: CachedNetworkImage(
        // width: DimensionsHelper.circleAvatarRadius,
        // height: DimensionsHelper.circleAvatarRadius,
        fit: BoxFit.cover,
        imageUrl: imageUrl,
        //ApiConfiguration.baseUrl+ model.tutorLogo ?? "",
        placeholder: (context, url) => const ImagePlaceHolderWidget(),
        errorWidget: (context, url, error) => const ImageErrorWidget(),
      ).cornerRadius(radius).circle().shadowSm.build(context),
      //.cornerRadius(DimensionsHelper.cardRadiusXXLg), //.p8(),
    ).centered();
  }
}
