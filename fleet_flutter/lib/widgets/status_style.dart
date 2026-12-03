import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

/// Status colours and names in one place, so the whole app is consistent.
extension DeviceStatusStyle on DeviceStatus {
  String get label => switch (this) {
        DeviceStatus.online => 'Działa',
        DeviceStatus.warning => 'Ostrzeżenie',
        DeviceStatus.error => 'Awaria',
        DeviceStatus.offline => 'Offline',
      };

  Color get color => switch (this) {
        DeviceStatus.online => const Color(0xFF2E7D32),
        DeviceStatus.warning => const Color(0xFFB26A00),
        DeviceStatus.error => const Color(0xFFC62828),
        DeviceStatus.offline => const Color(0xFF616161),
      };

  IconData get icon => switch (this) {
        DeviceStatus.online => Icons.check_circle_outline,
        DeviceStatus.warning => Icons.warning_amber_rounded,
        DeviceStatus.error => Icons.error_outline,
        DeviceStatus.offline => Icons.cloud_off_outlined,
      };
}

extension AlertSeverityStyle on AlertSeverity {
  String get label => switch (this) {
        AlertSeverity.info => 'Informacja',
        AlertSeverity.warning => 'Ostrzeżenie',
        AlertSeverity.critical => 'Krytyczny',
      };

  Color get color => switch (this) {
        AlertSeverity.info => const Color(0xFF1565C0),
        AlertSeverity.warning => const Color(0xFFB26A00),
        AlertSeverity.critical => const Color(0xFFC62828),
      };

  IconData get icon => switch (this) {
        AlertSeverity.info => Icons.info_outline,
        AlertSeverity.warning => Icons.warning_amber_rounded,
        AlertSeverity.critical => Icons.report_outlined,
      };
}

/// Small device status label.
class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key});

  final DeviceStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: 14, color: status.color),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              color: status.color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
