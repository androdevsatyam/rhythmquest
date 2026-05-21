import 'package:intl/intl.dart';

/// DateTime formatting extensions.
extension DateTimeExtensions on DateTime {
  String toDisplayDate() => DateFormat('MMM d, yyyy').format(this);

  String toRelative() {
    final diff = DateTime.now().difference(this);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    return '${diff.inMinutes}m ago';
  }
}
