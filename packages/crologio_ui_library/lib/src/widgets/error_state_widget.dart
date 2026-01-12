import '../../crologio_ui_library.dart';

class ErrorStateWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onRetry;
  final String? retryText;
  final bool isLoading;
  final IconData? icon;

  const ErrorStateWidget({
    super.key,
    this.title = 'Something went wrong',
    this.subtitle = 'Unable to load data. Please try again.',
    required this.onRetry,
    this.retryText,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i16,
        vertical: Insets.i20,
      ),
      decoration: BoxDecoration(
        color: context.themeData.colorScheme.onPrimary,
        border: Border.all(
          color: context.themeData.colorScheme.outline.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(AppRadius.r10),
      ),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Error Icon
              Container(
                width: AppSizes.s80,
                height: AppSizes.s80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.themeData.colorScheme.error.withValues(
                    alpha: 0.1,
                  ),
                ),
                child: Icon(
                  icon ?? Icons.error_outline,
                  size: AppSizes.s40,
                  color: context.themeData.colorScheme.error,
                ),
              ),
              VSpace(AppSizes.s24),

              // Title
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.themeData.colorScheme.error,
                ),
                textAlign: TextAlign.center,
              ),
              VSpace(AppSizes.s12),

              // Message
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: context.themeData.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),

              // Retry button
              VSpace(AppSizes.s24),
              ElevatedButton.icon(
                onPressed: isLoading ? null : onRetry,
                icon: isLoading
                    ? SizedBox(
                        width: AppSizes.s16,
                        height: AppSizes.s16,
                        child: CircularAnimationIndicator(),
                      )
                    : const Icon(Icons.refresh),
                label: Text(retryText ?? 'Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
