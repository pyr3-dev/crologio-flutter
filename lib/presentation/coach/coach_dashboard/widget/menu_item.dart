/* import '../../../../export.dart';

PopupMenuItem<String> menuItem({
  required IconData icon,
  required String text,
  required String value,
  int? badge,
}) {
  return PopupMenuItem<String>(
    value: value,
    child: Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: Colors.black),
            if (badge != null)
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    badge.toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Text(text),
      ],
    ),
  );
}
 */