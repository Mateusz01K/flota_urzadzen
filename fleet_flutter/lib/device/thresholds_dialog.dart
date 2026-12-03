import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';

import '../api.dart';

/// Changes the allowed temperature range of a device.
class ThresholdsDialog extends StatefulWidget {
  const ThresholdsDialog({super.key, required this.device});

  final Device device;

  @override
  State<ThresholdsDialog> createState() => _ThresholdsDialogState();
}

class _ThresholdsDialogState extends State<ThresholdsDialog> {
  late final _min =
      TextEditingController(text: '${widget.device.minTemperature}');
  late final _max =
      TextEditingController(text: '${widget.device.maxTemperature}');
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  double? _number(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  Future<void> _save() async {
    final min = _number(_min.text);
    final max = _number(_max.text);
    if (min == null || max == null) {
      setState(() => _error = 'Podaj obie wartości jako liczby');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final updated = await client.fleet
          .updateThresholds(widget.device.id!, min, max);
      if (mounted) Navigator.pop(context, updated);
    } catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = errorMessage(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const keyboard = TextInputType.numberWithOptions(
      decimal: true,
      signed: true,
    );
    return AlertDialog(
      title: const Text('Zakres temperatury'),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _min,
                    keyboardType: keyboard,
                    decoration: const InputDecoration(labelText: 'Min. °C'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _max,
                    keyboardType: keyboard,
                    decoration: const InputDecoration(labelText: 'Maks. °C'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Nowy zakres działa od następnego odczytu.'),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Anuluj'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Zapisuję…' : 'Zapisz'),
        ),
      ],
    );
  }
}
