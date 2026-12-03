import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../util/format.dart';
import 'status_style.dart';

/// Alert row. The "Potwierdź" (acknowledge) button is shown only for open alerts.
class AlertTile extends StatefulWidget {
  const AlertTile({
    super.key,
    required this.alert,
    this.deviceName,
    this.onAcknowledge,
    this.onTap,
  });

  final DeviceAlert alert;
  final String? deviceName;

  /// Returns an error message, or null on success.
  final Future<String?> Function()? onAcknowledge;
  final VoidCallback? onTap;

  @override
  State<AlertTile> createState() => _AlertTileState();
}

class _AlertTileState extends State<AlertTile> {
  bool _busy = false;

  Future<void> _acknowledge() async {
    setState(() => _busy = true);
    final error = await widget.onAcknowledge!();
    if (!mounted) return;
    setState(() => _busy = false);
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final alert = widget.alert;
    final acknowledged = alert.acknowledgedAt != null;
    final details = [
      if (widget.deviceName != null) widget.deviceName!,
      formatDateTime(alert.createdAt),
      if (acknowledged) 'potwierdzony ${formatDateTime(alert.acknowledgedAt!)}',
    ].join(' · ');

    return ListTile(
      onTap: widget.onTap,
      leading: Icon(
        alert.severity.icon,
        color: acknowledged
            ? Theme.of(context).disabledColor
            : alert.severity.color,
      ),
      title: Text(
        alert.message,
        style: acknowledged
            ? TextStyle(color: Theme.of(context).disabledColor)
            : null,
      ),
      subtitle: Text(details),
      trailing: acknowledged || widget.onAcknowledge == null
          ? null
          : _busy
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : TextButton(
                  onPressed: _acknowledge,
                  child: const Text('Potwierdź'),
                ),
    );
  }
}
