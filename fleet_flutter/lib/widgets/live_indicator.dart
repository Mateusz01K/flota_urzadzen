import 'package:material_ui/material_ui.dart';

/// "Na żywo" / "Łączenie…" (live / connecting) dot next to the header.
class LiveIndicator extends StatelessWidget {
  const LiveIndicator({super.key, required this.isLive});

  final bool isLive;

  @override
  Widget build(BuildContext context) {
    final color = isLive ? const Color(0xFF2E7D32) : const Color(0xFF9E9E9E);
    return Tooltip(
      message: isLive
          ? 'Zmiany przychodzą z serwera na bieżąco'
          : 'Brak połączenia na żywo, ponawiam…',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            isLive ? 'Na żywo' : 'Łączenie…',
            style: TextStyle(color: color, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
