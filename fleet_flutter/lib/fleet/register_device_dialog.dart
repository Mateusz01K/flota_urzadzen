import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../api.dart';

/// Device registration form. After saving it shows the API key
/// (only once) and returns the new device.
class RegisterDeviceDialog extends StatefulWidget {
  const RegisterDeviceDialog({super.key});

  @override
  State<RegisterDeviceDialog> createState() => _RegisterDeviceDialogState();
}

class _RegisterDeviceDialogState extends State<RegisterDeviceDialog> {
  final _form = GlobalKey<FormState>();
  final _serial = TextEditingController();
  final _name = TextEditingController();
  final _location = TextEditingController();
  final _min = TextEditingController(text: '2');
  final _max = TextEditingController(text: '8');

  bool _saving = false;
  String? _error;
  DeviceCredentials? _created;

  @override
  void dispose() {
    for (final c in [_serial, _name, _location, _min, _max]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _number(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Pole wymagane' : null;

  String? _temperature(String? v) =>
      _number(v ?? '') == null ? 'Podaj liczbę' : null;

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final created = await client.fleet.registerDevice(
        _serial.text,
        _name.text,
        _location.text,
        _number(_min.text)!,
        _number(_max.text)!,
      );
      setState(() => _created = created);
    } catch (e) {
      setState(() => _error = errorMessage(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final created = _created;
    if (created != null) return _keyView(created);

    return AlertDialog(
      title: const Text('Nowe urządzenie'),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _serial,
                decoration: const InputDecoration(
                  labelText: 'Numer seryjny',
                  hintText: 'np. AUT-007',
                ),
                textCapitalization: TextCapitalization.characters,
                validator: _required,
              ),
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Nazwa'),
                validator: _required,
              ),
              TextFormField(
                controller: _location,
                decoration: const InputDecoration(labelText: 'Lokalizacja'),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _min,
                      decoration:
                          const InputDecoration(labelText: 'Min. temp. °C'),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      validator: _temperature,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _max,
                      decoration:
                          const InputDecoration(labelText: 'Maks. temp. °C'),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      validator: _temperature,
                    ),
                  ),
                ],
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Anuluj'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(_saving ? 'Zapisuję…' : 'Zarejestruj'),
        ),
      ],
    );
  }

  Widget _keyView(DeviceCredentials created) {
    return AlertDialog(
      title: Text('Dodano ${created.device.serialNumber}'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Klucz API do wgrania w urządzenie. Serwer zapisuje tylko jego '
              'skrót, więc później nie da się go odczytać.',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SelectableText(
                    created.apiKey,
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                ),
                IconButton(
                  tooltip: 'Kopiuj',
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: created.apiKey));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Skopiowano klucz')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(context, created.device),
          child: const Text('Gotowe'),
        ),
      ],
    );
  }
}
