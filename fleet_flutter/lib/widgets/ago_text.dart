import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../util/format.dart';

/// Text like "12 s temu" that refreshes itself every second.
class AgoText extends StatefulWidget {
  const AgoText(this.time, {super.key, this.style});

  final DateTime? time;
  final TextStyle? style;

  @override
  State<AgoText> createState() => _AgoTextState();
}

class _AgoTextState extends State<AgoText> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(formatAgo(widget.time), style: widget.style);
  }
}
