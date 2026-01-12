import 'package:crologio_ui_library/crologio_ui_library.dart';

class CustomAppLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final Color? color;

  const CustomAppLogo({super.key, this.width, this.height, this.color});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AssetConstants.icCrologioLogoPNG,
      width: width ?? AppSizes.s150,
      height: height ?? AppSizes.s150,
      color: color,
      fit: BoxFit.contain,
    );
  }
}
