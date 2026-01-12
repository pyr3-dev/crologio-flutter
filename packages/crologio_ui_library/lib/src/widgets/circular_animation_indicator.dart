import 'package:crologio_ui_library/crologio_ui_library.dart';

class CircularAnimationIndicator extends StatelessWidget {
  const CircularAnimationIndicator({
    super.key,
    this.size,
    this.color,
    this.secondRingColor,
    this.thirdRingColor,
  });

  final double? size;
  final Color? color;
  final Color? secondRingColor;
  final Color? thirdRingColor;

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.discreteCircle(
      color: color ?? Theme.of(context).colorScheme.primary,
      secondRingColor:
          secondRingColor ?? context.themeData.colorScheme.secondary,
      thirdRingColor:
          thirdRingColor ?? context.themeData.colorScheme.onSecondaryContainer,
      size: size ?? AppSizes.s30,
    );
  }
}
