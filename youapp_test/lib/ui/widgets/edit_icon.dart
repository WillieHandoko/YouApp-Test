import 'package:flutter/material.dart';

class EditIcon extends StatelessWidget {
  const EditIcon({
    super.key,
    this.onTap,
    this.assetPath,
    this.size = 18,
    this.padding = const EdgeInsets.all(8),
  });

  final VoidCallback? onTap;
  final String? assetPath;
  final double size;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final iconWidget = assetPath != null
        ? Image.asset(assetPath!, width: size, height: size)
        : Icon(Icons.edit_outlined, size: size, color: Theme.of(context).colorScheme.onSurface);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(padding: padding, child: iconWidget),
    );
  }
}
