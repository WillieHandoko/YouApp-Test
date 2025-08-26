import 'package:flutter/material.dart';

class ChipPill extends StatelessWidget {
  const ChipPill(this.text, {super.key, this.icon, this.onDelete});
  final String text;
  final IconData? icon;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: cs.surface.withOpacity(0.75),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14), const SizedBox(width: 6),
          ],
          Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
          if (onDelete != null) ...[
            const SizedBox(width: 6),
            GestureDetector(onTap: onDelete, child: const Icon(Icons.close, size: 14)),
          ],
        ],
      ),
    );
  }
}
