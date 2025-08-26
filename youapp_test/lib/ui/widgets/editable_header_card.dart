import 'package:flutter/material.dart';
import 'app_card.dart';
import 'edit_icon.dart';

class EditableHeaderCard extends StatelessWidget {
  const EditableHeaderCard({
    super.key,
    required this.child,
    this.height = 160,
    this.onEdit,
    this.editAsset,
  });

  final Widget child;
  final double height;
  final VoidCallback? onEdit;
  final String? editAsset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppCard(height: height, padding: EdgeInsets.zero, child: child),
        Positioned(top: 4, right: 0, child: EditIcon(onTap: onEdit, assetPath: editAsset)),
      ],
    );
  }
}
