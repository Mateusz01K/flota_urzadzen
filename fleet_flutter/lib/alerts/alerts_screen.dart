import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../device/device_screen.dart';
import '../fleet/fleet_controller.dart';
import '../widgets/alert_tile.dart';
import 'alerts_controller.dart';

/// All open fleet alerts: critical first, then newest.
class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key, required this.fleet, required this.alerts});

  final FleetController fleet;
  final AlertsController alerts;

  void _openDevice(BuildContext context, DeviceAlert alert) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => DeviceScreen(
        deviceId: alert.deviceId,
        fleet: fleet,
        alerts: alerts,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([fleet, alerts]),
      builder: (context, _) {
        final open = alerts.open;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Text(
                'Alerty (${open.length})',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            if (alerts.error != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  alerts.error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            Expanded(
              child: open.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.task_alt, size: 48),
                          SizedBox(height: 8),
                          Text('Brak otwartych alertów'),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: open.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final alert = open[i];
                        final device =
                            alert.device ?? fleet.byId(alert.deviceId);
                        return AlertTile(
                          key: ValueKey(alert.id),
                          alert: alert,
                          deviceName: device == null
                              ? 'Urządzenie #${alert.deviceId}'
                              : '${device.name} (${device.serialNumber})',
                          onAcknowledge: () => alerts.acknowledge(alert),
                          onTap: () => _openDevice(context, alert),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
