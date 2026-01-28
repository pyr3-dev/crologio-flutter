import 'package:shimmer/shimmer.dart';

import 'package:crologio/export.dart';

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback? onRetry;
  final bool showRetry;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.onRetry,
    this.showRetry = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(Insets.i40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(Insets.i24),
              decoration: BoxDecoration(
                color: CrologioTheme.surfaceVariantColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 64, color: CrologioTheme.primaryColor),
            ),
            SizedBox(height: Insets.i24),
            Text(
              title,
              style: CrologioTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: Insets.i12),
            Text(
              description,
              style: CrologioTheme.bodyMedium.copyWith(
                color: CrologioTheme.onSurfaceVariantColor,
              ),
              textAlign: TextAlign.center,
            ),
            if (showRetry && onRetry != null) ...[
              SizedBox(height: Insets.i24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CrologioTheme.primaryColor,
                  foregroundColor: CrologioTheme.onPrimaryColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class LoadingShimmer extends StatelessWidget {
  final double height;
  final double? width;
  final BorderRadius? borderRadius;

  const LoadingShimmer({
    super.key,
    this.height = 20,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: CrologioTheme.surfaceVariantColor,
      highlightColor: CrologioTheme.surfaceColor,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: CrologioTheme.surfaceColor,
          borderRadius: borderRadius ?? BorderRadius.circular(AppRadius.r8),
        ),
      ),
    );
  }
}
