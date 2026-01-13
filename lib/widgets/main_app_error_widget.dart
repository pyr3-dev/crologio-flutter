
import '../export.dart';

class ErrorScreen extends StatelessWidget {
  final FlutterErrorDetails details;

  const ErrorScreen({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        color: context.themeData.scaffoldBackgroundColor,
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: context.themeData.cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.themeData.dividerColor.withValues(alpha: 0.1),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Error Icon
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: CrologioTheme.errorColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.error_outline_rounded,
                    color: CrologioTheme.errorColor,
                    size: 64,
                  ),
                ),

                const SizedBox(height: 24),

                // Title
                Text(
                  'Oops! Something went wrong',
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.themeData.colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                // Description
                if (kDebugMode) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: CrologioTheme.errorColor.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: CrologioTheme.errorColor.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      details.exception.toString(),
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: CrologioTheme.errorColor,
                        fontFamily: 'monospace',
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Stack trace in debug mode
                  if (details.stack != null)
                    Container(
                      constraints: const BoxConstraints(maxHeight: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context
                            .themeData
                            .colorScheme
                            .surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SingleChildScrollView(
                        child: Text(
                          details.stack.toString(),
                          style: context.textTheme.bodySmall?.copyWith(
                            fontFamily: 'monospace',
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                ] else
                  Text(
                    'We\'re working to fix this issue. Please try restarting the app.',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.themeData.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),

                const SizedBox(height: 32),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          // Copy error details to clipboard in debug mode
                          if (kDebugMode) {
                            Clipboard.setData(
                              ClipboardData(
                                text:
                                    '${details.exception}\n\n${details.stack}',
                              ),
                            );
                            Get.showSnackbar(
                              const GetSnackBar(
                                message: 'Error details copied to clipboard',
                                duration: Duration(seconds: 2),
                                backgroundColor:
                                    CrologioTheme.secondaryColor,
                              ),
                            );
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(
                            color: context.themeData.dividerColor,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              kDebugMode
                                  ? Icons.copy_rounded
                                  : Icons.refresh_rounded,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              kDebugMode ? 'Copy Error' : 'Try Again',
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAllNamed(AppRoutes.splash);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CrologioTheme.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.restart_alt_rounded, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Restart App',
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
