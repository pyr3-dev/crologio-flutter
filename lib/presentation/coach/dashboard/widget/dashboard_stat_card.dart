import 'package:crologio/export.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final VoidCallback? onTap;
  final bool isLoading;

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    /* if (isLoading) {
      return Shimmer.fromColors(
        baseColor: CrologioTheme.surfaceVariantColor,
        highlightColor: CrologioTheme.surfaceColor,
        child: Container(
          padding: EdgeInsets.all(Insets.i16),
          decoration: BoxDecoration(
            color: CrologioTheme.surfaceColor,
            borderRadius: BorderRadius.circular(AppRadius.r16),
          ),
        ),
      );
    } */

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Insets.i16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.r16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: CrologioTheme.titleSmall.copyWith(
                color: CrologioTheme.onPrimaryColor,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: Insets.i12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: CrologioTheme.displayMedium.copyWith(
                      color: CrologioTheme.onPrimaryColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: CrologioTheme.onPrimaryColor,
                  size: 24,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
