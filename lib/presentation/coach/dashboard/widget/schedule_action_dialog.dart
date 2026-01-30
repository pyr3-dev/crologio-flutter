import 'package:crologio/export.dart';

class ScheduleActionDialog {
  static Future<bool?> showDeleteConfirmation({
    required BuildContext context,
    required String title,
    required String message,
    int count = 1,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20),
        ),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Insets.i8),
              decoration: BoxDecoration(
                color: CrologioTheme.errorColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.r10),
              ),
              child: Icon(
                Icons.delete_forever,
                color: CrologioTheme.errorColor,
                size: 24,
              ),
            ),
            SizedBox(width: Insets.i12),
            Expanded(child: Text(title, style: CrologioTheme.titleLarge)),
          ],
        ),
        content: Text(message, style: CrologioTheme.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Cancel',
              style: CrologioTheme.labelLarge.copyWith(
                color: CrologioTheme.primaryColor,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: CrologioTheme.errorColor,
              foregroundColor: CrologioTheme.onErrorColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r10),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: Insets.i24,
                vertical: Insets.i12,
              ),
            ),
            child: Text(
              'Delete',
              style: CrologioTheme.labelLarge.copyWith(
                color: CrologioTheme.onErrorColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void showActions({
    required BuildContext context,
    required List<ActionItem> actions,
  }) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r20),
        ),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: Insets.i12),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: CrologioTheme.outlineVariantColor,
                borderRadius: BorderRadius.circular(AppRadius.r10),
              ),
            ),
            ...actions.map(
              (action) => ListTile(
                leading: Container(
                  padding: EdgeInsets.all(Insets.i8),
                  decoration: BoxDecoration(
                    color: action.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.r10),
                  ),
                  child: Icon(action.icon, color: action.color, size: 22),
                ),
                title: Text(
                  action.label,
                  style: CrologioTheme.titleMedium.copyWith(
                    color: action.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  action.onTap();
                },
              ),
            ),
            SizedBox(height: Insets.i16),
          ],
        ),
      ),
    );
  }
}

class ActionItem {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const ActionItem({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
