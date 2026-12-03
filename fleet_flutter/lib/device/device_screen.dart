import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../alerts/alerts_controller.dart';
import '../api.dart';
import '../fleet/fleet_controller.dart';
import '../util/format.dart';
import '../util/live_subscription.dart';
import '../widgets/ago_text.dart';
import '../widgets/alert_tile.dart';
import '../widgets/status_style.dart';
import 'temperature_chart.dart';
import 'thresholds_dialog.dart';

/// Device details: state, live temperature chart,
/// hourly stats from the database and alert history.
class DeviceScreen extends StatefulWidget {
  const DeviceScreen({
    super.key,
    required this.deviceId,
    required this.fleet,
    required this.alerts,
  });

  final int deviceId;
  final FleetController fleet;
  final AlertsController alerts;

  @override
  State<DeviceScreen> createState() => _DeviceScreenState();
}

class _DeviceScreenState extends State<DeviceScreen> {
  static const _chartPoints = 120;

  List<TelemetryReading> _readings = [];
  List<HourlyStat> _stats = [];
  List<DeviceAlert> _deviceAlerts = [];
  bool _loading = true;
  String? _error;
  int _alertsRevision = -1;

  late final LiveSubscription<TelemetryReading> _live = LiveSubscription(
    open: () => client.telemetry.watch(widget.deviceId),
    onData: _onReading,
    onReconnect: _loadHistory,
    onLiveChanged: (_) {},
  );

  @override
  void initState() {
    super.initState();
    widget.alerts.addListener(_onAlertsChanged);
    _loadAll().then((_) => _live.start());
  }

  @override
  void dispose() {
    widget.alerts.removeListener(_onAlertsChanged);
    _live.close();
    super.dispose();
  }

  Future<void> _loadAll() async {
    // On the first call (from initState) _loading is already true,
    // and setState is not allowed in initState.
    if (!_loading) setState(() => _loading = true);
    await Future.wait([_loadHistory(), _loadStats(), _loadAlerts()]);
    if (mounted) setState(() => _loading = false);
  }

  /// Runs the load and shows an error if there is one. Returns `true` on success.
  Future<bool> _guard(Future<void> Function() load) async {
    try {
      await load();
      if (mounted) setState(() => _error = null);
      return true;
    } catch (e) {
      if (mounted) setState(() => _error = errorMessage(e));
      return false;
    }
  }

  Future<bool> _loadHistory() => _guard(() async {
        final readings = await client.telemetry
            .history(widget.deviceId, limit: _chartPoints);
        if (mounted) setState(() => _readings = readings);
      });

  Future<bool> _loadStats() => _guard(() async {
        final stats =
            await client.telemetry.hourlyStats(widget.deviceId, hours: 24);
        if (mounted) setState(() => _stats = stats.reversed.toList());
      });

  Future<bool> _loadAlerts() => _guard(() async {
        final alerts = await client.alert.forDevice(widget.deviceId);
        if (mounted) setState(() => _deviceAlerts = alerts);
      });

  void _onReading(TelemetryReading reading) {
    setState(() {
      final next = [..._readings, reading];
      _readings = next.length > _chartPoints
          ? next.sublist(next.length - _chartPoints)
          : next;
    });
  }

  void _onAlertsChanged() {
    if (widget.alerts.revision == _alertsRevision) return;
    _alertsRevision = widget.alerts.revision;
    _loadAlerts();
  }

  Future<void> _editThresholds(Device device) async {
    final updated = await showDialog<Device>(
      context: context,
      builder: (_) => ThresholdsDialog(device: device),
    );
    if (updated != null) widget.fleet.upsert(updated);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.fleet,
      builder: (context, _) {
        final device = widget.fleet.byId(widget.deviceId);
        if (device == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Nie znaleziono urządzenia')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('${device.name} · ${device.serialNumber}'),
            actions: [
              StatusBadge(device.status),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Zmień zakres temperatury',
                icon: const Icon(Icons.tune),
                onPressed: () => _editThresholds(device),
              ),
              IconButton(
                tooltip: 'Odśwież',
                icon: const Icon(Icons.refresh),
                onPressed: _loadAll,
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: _loading
              ? const Center(child: CircularProgressIndicator())
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final main = [
                      if (_error != null) _errorText(context),
                      _StateSection(device: device),
                      _section(
                        context,
                        'Temperatura – ostatnie odczyty',
                        _readings.isEmpty
                            ? const Padding(
                                padding: EdgeInsets.all(24),
                                child: Text(
                                  'Brak odczytów. Uruchom symulator '
                                  '(simulator/simulator.py).',
                                ),
                              )
                            : TemperatureChart(
                                readings: _readings,
                                minTemperature: device.minTemperature,
                                maxTemperature: device.maxTemperature,
                              ),
                      ),
                      _section(
                        context,
                        'Ostatnie 24 h (agregacja w PostgreSQL)',
                        _StatsTable(stats: _stats),
                      ),
                    ];
                    final alerts = _section(
                      context,
                      'Alerty urządzenia',
                      _alertsList(),
                    );

                    if (constraints.maxWidth >= 1100) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ListView(
                              padding: const EdgeInsets.all(24),
                              children: _spaced(main),
                            ),
                          ),
                          SizedBox(
                            width: 400,
                            child: ListView(
                              padding:
                                  const EdgeInsets.fromLTRB(0, 24, 24, 24),
                              children: [alerts],
                            ),
                          ),
                        ],
                      );
                    }
                    return ListView(
                      padding: const EdgeInsets.all(16),
                      children: _spaced([...main, alerts]),
                    );
                  },
                ),
        );
      },
    );
  }

  List<Widget> _spaced(List<Widget> children) => [
        for (final child in children) ...[child, const SizedBox(height: 16)],
      ];

  Widget _errorText(BuildContext context) => Text(
        _error!,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );

  Widget _alertsList() {
    if (_deviceAlerts.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Brak alertów'),
      );
    }
    return Column(
      children: [
        for (final alert in _deviceAlerts)
          AlertTile(
            key: ValueKey(alert.id),
            alert: alert,
            onAcknowledge: () => widget.alerts.acknowledge(alert),
          ),
      ],
    );
  }

  Widget _section(BuildContext context, String title, Widget child) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

/// Tiles with the current device state.
class _StateSection extends StatelessWidget {
  const _StateSection({required this.device});

  final Device device;

  @override
  Widget build(BuildContext context) {
    final stock = device.stockPercent;
    final tiles = <(IconData, String, Widget)>[
      (
        Icons.thermostat,
        'Temperatura',
        Text(
          '${formatTemperature(device.temperature)}\n'
          'zakres ${formatTemperature(device.minTemperature)} – '
          '${formatTemperature(device.maxTemperature)}',
        ),
      ),
      (Icons.inventory_2_outlined, 'Zapas', Text(stock == null ? '—' : '$stock%')),
      (
        Icons.door_front_door_outlined,
        'Drzwi serwisowe',
        Text(device.doorOpen ? 'Otwarte' : 'Zamknięte'),
      ),
      (Icons.schedule, 'Ostatni kontakt', AgoText(device.lastSeenAt)),
      (Icons.place_outlined, 'Lokalizacja', Text(device.location)),
      (Icons.memory, 'Oprogramowanie', Text(device.firmwareVersion)),
      if (device.errorCode != null)
        (
          Icons.error_outline,
          'Kod błędu',
          Text(
            device.errorCode!,
            style: TextStyle(color: DeviceStatus.error.color),
          ),
        ),
    ];

    final labelStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        );

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (icon, label, value) in tiles)
          SizedBox(
            width: 200,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label, style: labelStyle),
                          const SizedBox(height: 2),
                          value,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Table with the `hourlyStats` result (newest hour on top).
class _StatsTable extends StatelessWidget {
  const _StatsTable({required this.stats});

  final List<HourlyStat> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) {
      return const Text('Brak danych z ostatnich 24 godzin');
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowHeight: 36,
        dataRowMinHeight: 32,
        dataRowMaxHeight: 36,
        columns: const [
          DataColumn(label: Text('Godzina')),
          DataColumn(label: Text('Śr. temp.'), numeric: true),
          DataColumn(label: Text('Min'), numeric: true),
          DataColumn(label: Text('Maks'), numeric: true),
          DataColumn(label: Text('Min. zapas'), numeric: true),
          DataColumn(label: Text('Odczytów'), numeric: true),
        ],
        rows: [
          for (final s in stats)
            DataRow(cells: [
              DataCell(Text(formatDateTime(s.hour))),
              DataCell(Text(formatTemperature(s.avgTemperature))),
              DataCell(Text(formatTemperature(s.minTemperature))),
              DataCell(Text(formatTemperature(s.maxTemperature))),
              DataCell(Text('${s.minStockPercent}%')),
              DataCell(Text('${s.readings}')),
            ]),
        ],
      ),
    );
  }
}
