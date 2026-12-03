import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../alerts/alerts_controller.dart';
import '../device/device_screen.dart';
import '../widgets/live_indicator.dart';
import '../widgets/status_style.dart';
import 'device_card.dart';
import 'fleet_controller.dart';
import 'register_device_dialog.dart';

/// Main screen: fleet summary, status filter, search and tiles.
class FleetScreen extends StatefulWidget {
  const FleetScreen({super.key, required this.fleet, required this.alerts});

  final FleetController fleet;
  final AlertsController alerts;

  @override
  State<FleetScreen> createState() => _FleetScreenState();
}

class _FleetScreenState extends State<FleetScreen> {
  DeviceStatus? _statusFilter;
  String _query = '';

  List<Device> _visible(List<Device> all) {
    final q = _query.trim().toLowerCase();
    return all.where((d) {
      if (_statusFilter != null && d.status != _statusFilter) return false;
      if (q.isEmpty) return true;
      return d.name.toLowerCase().contains(q) ||
          d.serialNumber.toLowerCase().contains(q) ||
          d.location.toLowerCase().contains(q);
    }).toList();
  }

  void _openDevice(Device device) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => DeviceScreen(
        deviceId: device.id!,
        fleet: widget.fleet,
        alerts: widget.alerts,
      ),
    ));
  }

  Future<void> _register() async {
    final device = await showDialog<Device>(
      context: context,
      builder: (_) => const RegisterDeviceDialog(),
    );
    if (device != null) widget.fleet.upsert(device);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([widget.fleet, widget.alerts]),
      builder: (context, _) {
        final fleet = widget.fleet;
        final all = fleet.devices;
        final visible = _visible(all);

        return CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              sliver: SliverToBoxAdapter(child: _header(context, fleet)),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverToBoxAdapter(child: _filters(fleet, all.length)),
            ),
            if (fleet.error != null)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                sliver: SliverToBoxAdapter(
                  child: _ErrorBanner(fleet.error!, onRetry: fleet.load),
                ),
              ),
            if (fleet.isLoading)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (visible.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(
                    all.isEmpty
                        ? 'Brak urządzeń. Dodaj pierwsze przyciskiem u góry.'
                        : 'Żadne urządzenie nie pasuje do filtra.',
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(24),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 360,
                    mainAxisExtent: 196,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    childCount: visible.length,
                    (context, i) {
                      final device = visible[i];
                      return DeviceCard(
                        device: device,
                        openAlerts: widget.alerts.openCountFor(device.id!),
                        onTap: () => _openDevice(device),
                      );
                    },
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _header(BuildContext context, FleetController fleet) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Flota urządzeń',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(width: 16),
            LiveIndicator(isLive: fleet.isLive),
          ],
        ),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 260,
              child: TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Szukaj: nazwa, numer, miejsce',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            FilledButton.icon(
              onPressed: _register,
              icon: const Icon(Icons.add),
              label: const Text('Dodaj urządzenie'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _filters(FleetController fleet, int total) {
    Widget chip(String label, int count, DeviceStatus? status, Color? color) {
      final selected = _statusFilter == status;
      return FilterChip(
        selected: selected,
        showCheckmark: false,
        avatar: status == null
            ? null
            : Icon(status.icon, size: 18, color: color),
        label: Text('$label  $count'),
        onSelected: (_) => setState(() => _statusFilter = status),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        chip('Wszystkie', total, null, null),
        for (final status in DeviceStatus.values)
          chip(status.label, fleet.countWhere(status), status, status.color),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner(this.message, {required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.errorContainer,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: scheme.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: scheme.onErrorContainer),
              ),
            ),
            TextButton(onPressed: onRetry, child: const Text('Ponów')),
          ],
        ),
      ),
    );
  }
}
