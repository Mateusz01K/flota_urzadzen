import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../util/format.dart';
import '../widgets/ago_text.dart';
import '../widgets/status_style.dart';

/// Device tile in the fleet list.
class DeviceCard extends StatelessWidget {
  const DeviceCard({
    super.key,
    required this.device,
    required this.openAlerts,
    required this.onTap,
  });

  final Device device;
  final int openAlerts;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final offline = device.status == DeviceStatus.offline;
    final temperature = device.temperature;
    final temperatureOk = temperature == null ||
        (temperature >= device.minTemperature &&
            temperature <= device.maxTemperature);
    final stock = device.stockPercent;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: device.status.color.withValues(alpha: offline ? 0.2 : 0.5),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Opacity(
            opacity: offline ? 0.6 : 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        device.name,
                        style: theme.textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    StatusBadge(device.status),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${device.serialNumber} · ${device.location}',
                  style: muted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      Icons.thermostat,
                      size: 20,
                      color: temperatureOk
                          ? theme.colorScheme.onSurfaceVariant
                          : DeviceStatus.error.color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      formatTemperature(temperature),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: temperatureOk ? null : DeviceStatus.error.color,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '(${formatTemperature(device.minTemperature)}'
                      ' – ${formatTemperature(device.maxTemperature)})',
                      style: muted,
                    ),
                    const Spacer(),
                    if (device.doorOpen)
                      const Tooltip(
                        message: 'Drzwi serwisowe otwarte',
                        child: Icon(Icons.door_front_door_outlined, size: 20),
                      ),
                    if (openAlerts > 0) ...[
                      const SizedBox(width: 8),
                      Badge(
                        label: Text('$openAlerts'),
                        child: const Icon(
                          Icons.notifications_outlined,
                          size: 20,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('Zapas', style: muted),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (stock ?? 0) / 100,
                          minHeight: 8,
                          color: _stockColor(stock),
                          backgroundColor:
                              theme.colorScheme.surfaceContainerHighest,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 40,
                      child: Text(
                        stock == null ? '—' : '$stock%',
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.schedule, size: 14, color: muted?.color),
                    const SizedBox(width: 4),
                    AgoText(device.lastSeenAt, style: muted),
                    const Spacer(),
                    if (device.errorCode != null)
                      Text(
                        'Błąd ${device.errorCode}',
                        style: muted?.copyWith(
                          color: DeviceStatus.error.color,
                          fontWeight: FontWeight.w600,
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

  Color _stockColor(int? stock) {
    if (stock == null) return DeviceStatus.offline.color;
    if (stock <= 0) return DeviceStatus.error.color;
    if (stock < 20) return DeviceStatus.warning.color;
    return DeviceStatus.online.color;
  }
}
