import 'package:flutter/material.dart';

class EditTextSheet extends StatelessWidget {
  const EditTextSheet({super.key, required this.title, required this.controller, this.maxLines = 4});

  final String title;
  final TextEditingController controller;
  final int maxLines;

  static Future<String?> show(
    BuildContext context, {
    required String title,
    required String initial,
    int maxLines = 4,
  }) async {
    final c = TextEditingController(text: initial);
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (ctx) {
        final bottom = MediaQuery.of(ctx).viewInsets.bottom;
        return Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, bottom + 16),
          child: EditTextSheet(title: title, controller: c, maxLines: maxLines),
        );
      },
    );
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          maxLines: maxLines,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Type here…'),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('Save')),
        ),
      ],
    );
  }
}
